import os
from tkinter import Tk, filedialog, simpledialog

# Ocultar ventana principal
root = Tk()
root.withdraw()

# Seleccionar carpeta
carpeta = filedialog.askdirectory(title="Seleccione una carpeta")

if not carpeta:
    print("No se selecciono ninguna carpeta")
    exit()

# Solicitar alias
alias = simpledialog.askstring("Alias", "Introduzca el alias de las Imagenes: ")

if not alias:
    print("No se ingreso alias")
    exit()

# Extensiones validas
extensiones = (".jpg", ".jpeg", ".png")

contador = 1

# Renombrar los archivos
for archivo in os.listdir(carpeta):
    if archivo.lower().endswith(extensiones):
        ruta_vieja = os.path.join(carpeta, archivo)

        nueva_ext = os.path.splitext(archivo)[1].lower()
        nuevo_nombre = f"{alias}_{contador:03d}{nueva_ext}"
        nueva_ruta = os.path.join(carpeta, nuevo_nombre)

        os.rename(ruta_vieja, nueva_ruta)
        contador += 1
print("Renombrado completo")
