import os
import tkinter as tk
from tkinter import filedialog, messagebox, ttk
import pandas as pd
import psycopg2


class MapeadorApp:

    def __init__(self):
        self.root = tk.Tk()
        self.root.title("Mapeador Excel a PostgreSQL")
        self.root.geometry("500x400")
        self.root.eval("tk::PlaceWindow . center")

        self.ruta_excel = ""
        self.df_columnas = []
        self.conn_params = {}
        self.tablas_db = []
        self.columnas_postgres = []

        self.crear_pantalla_inicio()

    def crear_pantalla_inicio(self):
        self.limpiar_ventana()
        label = ttk.Label(
            self.root,
            text="Bienvenido al Mapeador de Datos",
            font=("Arial", 14, "bold"),
        )
        label.pack(pady=30)

        btn_excel = ttk.Button(
            self.root,
            text="Seleccionar Archivo Excel",
            command=self.seleccionar_excel,
        )
        btn_excel.pack(pady=20, ipadx=10, ipady=5)

    def seleccionar_excel(self):
        self.ruta_excel = filedialog.askopenfilename(
            title="Selecciona el archivo Excel",
            filetypes=[("Archivos de Excel", "*.xlsx *.xls")],
        )
        if not self.ruta_excel:
            return

        try:
            df = pd.read_excel(self.ruta_excel, nrows=1)
            self.df_columnas = [str(col).strip() for col in df.columns]
            self.pantalla_seleccionar_columnas_excel()
        except Exception as e:
            messagebox.showerror("Error", f"No se pudo leer el archivo Excel:\n{e}")

    def pantalla_seleccionar_columnas_excel(self):
        self.limpiar_ventana()
        lbl = ttk.Label(
            self.root,
            text="1. Selecciona las columnas del Excel que vas a usar:",
            font=("Arial", 11, "bold"),
        )
        lbl.pack(pady=10)

        frame = ttk.Frame(self.root)
        frame.pack(pady=10, fill=tk.BOTH, expand=True, padx=20)

        scrollbar = ttk.Scrollbar(frame)
        scrollbar.pack(side=tk.RIGHT, fill=tk.Y)

        self.listbox_excel = tk.Listbox(
            frame,
            selectmode=tk.EXTENDED,
            yscrollcommand=scrollbar.set,
            font=("Arial", 10),
        )
        for col in self.df_columnas:
            self.listbox_excel.insert(tk.END, col)
        self.listbox_excel.pack(side=tk.LEFT, fill=tk.BOTH, expand=True)
        scrollbar.config(command=self.listbox_excel.yview)

        btn_siguiente = ttk.Button(
            self.root, text="Siguiente", command=self.procesar_columnas_excel
        )
        btn_siguiente.pack(pady=15)

    def procesar_columnas_excel(self):
        indices = self.listbox_excel.curselection()
        if not indices:
            messagebox.showwarning(
                "Atención", "Por favor, selecciona al menos una columna del Excel."
            )
            return
        self.columnas_excel_elegidas = [self.df_columnas[i] for i in indices]
        self.pantalla_conexion_postgres()

    def pantalla_conexion_postgres(self):
        self.limpiar_ventana()
        self.root.geometry("450x450")
        ttk.Label(
            self.root, text="Conexión a PostgreSQL", font=("Arial", 12, "bold")
        ).pack(pady=10)

        fields = [
            ("Host:", "localhost"),
            ("Puerto:", "5432"),
            ("Usuario:", "postgres"),
            ("Contraseña:", ""),
            ("Base de Datos:", ""),
        ]
        self.entries = {}

        for label_text, default_value in fields:
            frame = ttk.Frame(self.root)
            frame.pack(pady=5, fill=tk.X, padx=40)
            lbl = ttk.Label(frame, text=label_text, width=15, anchor=tk.W)
            lbl.pack(side=tk.LEFT)

            show_char = "*" if "Contraseña" in label_text else ""
            entry = ttk.Entry(frame, show=show_char)
            entry.insert(0, default_value)
            entry.pack(side=tk.RIGHT, expand=True, fill=tk.X)
            self.entries[label_text] = entry

        btn_conectar = ttk.Button(
            self.root, text="Conectar y Listar Tablas", command=self.conectar_db
        )
        btn_conectar.pack(pady=20)

    def conectar_db(self):
        self.conn_params = {
            "host": self.entries["Host:"].get(),
            "port": self.entries["Puerto:"].get(),
            "user": self.entries["Usuario:"].get(),
            "password": self.entries["Contraseña:"].get(),
            "database": self.entries["Base de Datos:"].get(),
        }

        try:
            # CAMBIO CLAVE: Conexión nativa limpia con psycopg2 sin ORMs intermedios
            conn = psycopg2.connect(**self.conn_params)
            cursor = conn.cursor()

            query_tablas = """
                SELECT table_name 
                FROM information_schema.tables 
                WHERE table_schema = 'public' 
                ORDER BY table_name;
            """
            cursor.execute(query_tablas)
            self.tablas_db = [row[0] for row in cursor.fetchall()]

            cursor.close()
            conn.close()

            if not self.tablas_db:
                messagebox.showinfo(
                    "Info", "Conectado. No se encontraron tablas en 'public'."
                )
                return

            self.pantalla_seleccionar_tabla()
        except Exception as e:
            messagebox.showerror("Error de Conexión", f"No se pudo conectar:\n{e}")

    def pantalla_seleccionar_tabla(self):
        self.limpiar_ventana()
        self.root.geometry("450x300")
        ttk.Label(
            self.root,
            text="2. Selecciona la tabla de Postgres de destino:",
            font=("Arial", 11, "bold"),
        ).pack(pady=15)

        self.combo_tablas = ttk.Combobox(
            self.root, values=self.tablas_db, state="readonly", width=30
        )
        self.combo_tablas.pack(pady=10)
        self.combo_tablas.current(0)

        btn_siguiente = ttk.Button(
            self.root, text="Siguiente", command=self.procesar_tabla_destino
        )
        btn_siguiente.pack(pady=20)

    def procesar_tabla_destino(self):
        self.tabla_destino = self.combo_tablas.get()
        try:
            conn = psycopg2.connect(**self.conn_params)
            cursor = conn.cursor()

            # Forzamos la obtención estricta de nombres de columnas quitando cualquier comilla o espacio residual
            query_columnas = f"""
                SELECT column_name 
                FROM information_schema.columns 
                WHERE table_schema = 'public' AND table_name = %s
                ORDER BY ordinal_position;
            """
            cursor.execute(query_columnas, (self.tabla_destino,))

            # Limpieza absoluta del string devuelto por la base de datos
            self.columnas_postgres = [
                str(row[0]).replace('"', "").strip() for row in cursor.fetchall()
            ]

            cursor.close()
            conn.close()

            if not self.columnas_postgres:
                raise Exception(
                    "La tabla parece no tener columnas o no se pudo acceder a ellas."
                )

            self.pantalla_mapeo_columnas()
        except Exception as e:
            messagebox.showerror(
                "Error", f"No se pudieron obtener las columnas de la tabla:\n{e}"
            )

    def pantalla_mapeo_columnas(self):
        self.limpiar_ventana()
        self.root.geometry("600x500")

        main_frame = ttk.Frame(self.root)
        main_frame.pack(fill=tk.BOTH, expand=True, padx=10, pady=10)

        canvas = tk.Canvas(main_frame)
        scrollbar = ttk.Scrollbar(main_frame, orient="vertical", command=canvas.yview)
        self.scrollable_frame = ttk.Frame(canvas)

        self.scrollable_frame.bind(
            "<Configure>",
            lambda e: canvas.configure(scrollregion=canvas.bbox("all")),
        )
        canvas.create_window((0, 0), window=self.scrollable_frame, anchor="nw")
        canvas.configure(yscrollcommand=scrollbar.set)

        canvas.pack(side="left", fill="both", expand=True)
        scrollbar.pack(side="right", fill="y")

        ttk.Label(
            self.scrollable_frame,
            text="3. Asocia cada campo de Excel con su campo en Postgres:",
            font=("Arial", 11, "bold"),
        ).pack(pady=10, padx=10, anchor=tk.W)

        self.mapeo_dropdowns = {}

        for col_ex in self.columnas_excel_elegidas:
            frame_fila = ttk.Frame(self.scrollable_frame)
            frame_fila.pack(pady=5, fill=tk.X, padx=10)

            lbl_ex = ttk.Label(
                frame_fila, text=f"Excel: '{col_ex}' ➔", width=28, anchor=tk.W
            )
            lbl_ex.pack(side=tk.LEFT)

            # Cargamos la lista limpia de columnas obtenida a bajo nivel
            combo_pg = ttk.Combobox(
                frame_fila, values=self.columnas_postgres, state="readonly", width=28
            )
            combo_pg.pack(side=tk.RIGHT, expand=True, fill=tk.X)
            combo_pg.set("")  # Selección manual para verificar tipos

            self.mapeo_dropdowns[col_ex] = combo_pg

        btn_procesar = ttk.Button(
            self.root, text="Finalizar e Importar Datos", command=self.finalizar_carga
        )
        btn_procesar.pack(pady=15, side=tk.BOTTOM)

    def finalizar_carga(self):
        mapeo_final = {}
        for col_ex, combo in self.mapeo_dropdowns.items():
            col_pg = combo.get()
            if not col_pg:
                messagebox.showwarning(
                    "Advertencia",
                    f"Falta asignar un campo de destino en Postgres para la columna de Excel: '{col_ex}'",
                )
                return
            mapeo_final[col_ex] = col_pg

        resumen = "\n".join([f"• {k} ➔ {v}" for k, v in mapeo_final.items()])
        confirmar = messagebox.askyesno(
            "Confirmar Mapeo",
            f"Se inyectarán los datos en '{self.tabla_destino}':\n\n{resumen}\n\n¿Los tipos de datos son compatibles y deseas proceder?",
        )

        if confirmar:
            try:
                # 1. Leer Excel completo con las columnas seleccionadas
                df_completo = pd.read_excel(
                    self.ruta_excel, usecols=self.columnas_excel_elegidas
                )

                # 2. Conectamos nativamente para hacer la inserción limpia
                conn = psycopg2.connect(**self.conn_params)
                cursor = conn.cursor()

                # 3. Procesamos e insertamos fila por fila para asegurar la compatibilidad estricta
                for _, fila in df_completo.iterrows():
                    columnas_destino = []
                    valores = []

                    for col_excel_origen, col_postgres_destino in mapeo_final.items():
                        columnas_destino.append(f'"{col_postgres_destino}"')

                        # Manejo de valores nulos (NaN de Pandas)
                        val = fila[col_excel_origen]
                        if pd.isna(val):
                            valores.append(None)
                        else:
                            valores.append(val)

                    # Construimos la consulta escapando nombres de columnas con comillas dobles
                    str_columnas = ", ".join(columnas_destino)
                    str_placeholders = ", ".join(["%s"] * len(valores))
                    query_insert = f'INSERT INTO public."{self.tabla_destino}" ({str_columnas}) VALUES ({str_placeholders})'

                    cursor.execute(query_insert, valores)

                conn.commit()
                cursor.close()
                conn.close()

                messagebox.showinfo(
                    "Éxito",
                    "¡Los datos han sido inyectados correctamente fila por fila!",
                )
                self.root.destroy()
            except Exception as e:
                messagebox.showerror(
                    "Error de Carga",
                    f"Error al inyectar datos nativamente.\n\nDetalle:\n{e}",
                )

    def limpiar_ventana(self):
        for widget in self.root.winfo_children():
            widget.destroy()

    def iniciar(self):
        self.root.mainloop()


if __name__ == "__main__":
    app = MapeadorApp()
    app.iniciar()
