import os
import sys
from tkinter import Tk, filedialog, messagebox
import pdfplumber
import pandas as pd


def seleccionar_pdf_origen():
    """Abre una ventana para buscar y seleccionar el PDF de entrada."""
    root = Tk()
    root.withdraw()
    root.attributes("-topmost", True)

    ruta_pdf = filedialog.askopenfilename(
        title="1. Selecciona el archivo PDF a transformar",
        filetypes=[("Archivos PDF", "*.pdf")],
    )
    root.destroy()
    return ruta_pdf


def seleccionar_excel_destino(nombre_defecto=""):
    """
    Abre una ventana para que el usuario elija dónde guardar
    el archivo Excel y qué nombre ponerle.
    """
    root = Tk()
    root.withdraw()
    root.attributes("-topmost", True)

    # Sugerimos un nombre por defecto basado en el PDF
    nombre_sugerido = f"{nombre_defecto}_tabulado.xlsx"

    ruta_excel = filedialog.asksaveasfilename(
        title="2. ¿Dónde deseas guardar el archivo Excel?",
        initialfile=nombre_sugerido,
        defaultextension=".xlsx",
        filetypes=[("Libro de Excel", "*.xlsx")],
    )
    root.destroy()
    return ruta_excel


def pdf_a_excel(ruta_pdf, ruta_excel):
    """Lee el PDF seleccionado y lo guarda en la ruta de Excel especificada."""
    datos_completos = []

    with pdfplumber.open(ruta_pdf) as pdf:
        for i, pagina in enumerate(pdf.pages):
            tabla = pagina.extract_table()
            if tabla:
                df_pagina = pd.DataFrame(tabla)

                # Configurar encabezados con la primera página
                if i == 0:
                    df_pagina.columns = df_pagina.iloc[0]
                    df_pagina = df_pagina[1:]
                else:
                    if len(df_pagina.columns) == len(datos_completos[0].columns):
                        df_pagina.columns = datos_completos[0].columns

                datos_completos.append(df_pagina)

    if datos_completos:
        df_final = pd.concat(datos_completos, ignore_index=True)
        df_final.dropna(how="all", inplace=True)

        # Guarda exactamente en la ruta y nombre elegidos por el usuario
        df_final.to_excel(ruta_excel, index=False, sheet_name="Datos_PDF")
        return True
    return False


# --- FLUJO PRINCIPAL ---
if __name__ == "__main__":
    # 1. El usuario busca el archivo PDF original
    ruta_pdf = seleccionar_pdf_origen()

    if not ruta_pdf:
        print("Operación cancelada: No se seleccionó ningún PDF.")
        sys.exit()

    # Extraemos el nombre base del PDF para sugerirlo en el siguiente paso
    nombre_base = os.path.splitext(os.path.basename(ruta_pdf))[0]

    # 2. El usuario elige la carpeta de destino y el nombre del Excel
    ruta_excel = seleccionar_excel_destino(nombre_defecto=nombre_base)

    if not ruta_excel:
        print("Operación cancelada: No se seleccionó destino para el Excel.")
        sys.exit()

    # 3. Se ejecuta la transformación con las rutas elegidas
    try:
        exito = pdf_a_excel(ruta_pdf, ruta_excel)

        if exito:
            messagebox.showinfo(
                "Proceso Terminado",
                f"¡Archivo guardado con éxito!\n\nUbicación:\n{ruta_excel}",
            )
        else:
            messagebox.showwarning(
                "Advertencia",
                "El PDF se leyó correctamente, pero no se detectaron tablas para tabular.",
            )

    except Exception as e:
        messagebox.showerror(
            "Error", f"Ocurrió un problema al procesar el archivo:\n{e}"
        )
