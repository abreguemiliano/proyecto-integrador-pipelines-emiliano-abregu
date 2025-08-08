## en esta primer etapa RAW cargamos los dato tal como vienen normalizando los nombres de las columnas

import pandas as pd
from config.db_config import engine  # Asegurate de que db_config.py esté en el mismo directorio o en el PYTHONPATH

df_usuarios = pd.read_csv('data/2.Usuarios.csv')

##Conversion de tipos de datos:

#convertir a tipo string
df_usuarios['Nombre'] = df_usuarios['Nombre'].astype("string")

df_usuarios['Apellido'] = df_usuarios['Apellido'].astype("string")

df_usuarios['Email'] = df_usuarios['Email'].astype("string")

df_usuarios['DNI'] = df_usuarios['DNI'].astype(int)

df_usuarios.rename(columns={'Contraseña': 'contrasena'}, inplace=True)

df_usuarios['contrasena'] = df_usuarios['contrasena'].astype("string")

df_usuarios.columns = df_usuarios.columns.str.lower()

#eliminar duplicados

df_usuarios = df_usuarios.drop_duplicates(keep="first")

##Carga en base de datos RAW

try:
    df_usuarios.to_sql('raw_dim_usuarios', con=engine, if_exists='append', index=False)
    print("✅ Datos insertados correctamente.")
except Exception as e:
    print("❌ Error al insertar:")
    print(e)
    print("✅ Datos cargados exitosamente en la tabla 'dim_usuarios'.")
    
df_categorias = pd.read_csv('data/3.Categorias.csv')

#convertir a tipo string
df_categorias['Nombre'] = df_categorias['Nombre'].astype("string")

df_categorias['Descripcion'] = df_categorias['Descripcion'].astype("string")

df_categorias.columns = df_categorias.columns.str.lower()

#eliminar duplicados

df_categorias = df_categorias.drop_duplicates(keep="first")

try:
    df_categorias.to_sql('raw_dim_categorias', con=engine, if_exists='append', index=False)
    print("✅ Datos insertados correctamente.")
except Exception as e:
    print("❌ Error al insertar:")
    print(e)
    
    
df_productos = pd.read_csv('data/4.Productos.csv')

df_productos['Nombre'] = df_productos['Nombre'].astype("string")

df_productos['Descripcion'] = df_productos['Descripcion'].astype("string")

df_productos.columns = df_productos.columns.str.lower()

#eliminar duplicados

df_productos = df_productos.drop_duplicates(keep="first")

try:
    df_productos.to_sql('raw_dim_productos', con=engine, if_exists='append', index=False)
    print("✅ Datos insertados correctamente.")
except Exception as e:
    print("❌ Error al insertar:")
    print(e)


df_ordenes = pd.read_csv('data/5.ordenes.csv')

df_ordenes['FechaOrden'] = pd.to_datetime(df_ordenes['FechaOrden'], errors='coerce')

df_ordenes['Estado'] = df_ordenes['Estado'].astype("string")

df_ordenes.rename(columns={'FechaOrden': 'fecha_orden'}, inplace=True)

df_ordenes.rename(columns={'UsuarioID': 'usuario_id'}, inplace=True)

df_ordenes.columns = df_ordenes.columns.str.lower()

#eliminar duplicados

df_ordenes = df_ordenes.drop_duplicates(keep="first")

try:
    df_ordenes.to_sql('raw_fact_ordenes', con=engine, if_exists='append', index=False)
    print("✅ Datos insertados correctamente.")
except Exception as e:
    print("❌ Error al insertar:")
    print(e)
    

df_detalle_ordenes = pd.read_csv('data/6.detalle_ordenes.csv')
df_detalle_ordenes.rename(columns={'OrdenID': 'orden_id'}, inplace=True)
df_detalle_ordenes.rename(columns={'ProductoID': 'Producto_id'}, inplace=True)
df_detalle_ordenes.rename(columns={'PrecioUnitario': 'precio_unitario'}, inplace=True)

df_detalle_ordenes.columns = df_detalle_ordenes.columns.str.lower()

#eliminar duplicados

df_detalle_ordenes = df_detalle_ordenes.drop_duplicates(keep="first")

try:
    df_detalle_ordenes.to_sql('raw_fact_detalle_ordenes', con=engine, if_exists='append', index=False)
    print("✅ Datos insertados correctamente.")
except Exception as e:
    print("❌ Error al insertar:")
    print(e)
    
df_direcciones_envio = pd.read_csv('data/7.direcciones_envio.csv')

df_direcciones_envio['Calle'] = df_direcciones_envio['Calle'].astype("string")

df_direcciones_envio['Ciudad'] = df_direcciones_envio['Ciudad'].astype("string")

df_direcciones_envio['Departamento'] = df_direcciones_envio['Departamento'].astype("string")

df_direcciones_envio['Provincia'] = df_direcciones_envio['Provincia'].astype("string")

df_direcciones_envio['Distrito'] = df_direcciones_envio['Distrito'].astype("string")

df_direcciones_envio['Estado'] = df_direcciones_envio['Estado'].astype("string")

df_direcciones_envio['Pais'] = df_direcciones_envio['Pais'].astype("string")

df_direcciones_envio.columns = df_direcciones_envio.columns.str.lower()

df_direcciones_envio.rename(columns={'usuarioid': 'usuario_id'}, inplace=True)

df_direcciones_envio.rename(columns={'codigopostal': 'codigo_postal'}, inplace=True)

#eliminar duplicados

df_direcciones_envio = df_direcciones_envio.drop_duplicates(keep="first")


try:
    df_direcciones_envio.to_sql('raw_dim_direcciones_envio', con=engine, if_exists='append', index=False)
    print("✅ Datos insertados correctamente.")
except Exception as e:
    print("❌ Error al insertar:")
    print(e)
    
df_carrito = pd.read_csv('data/8.carrito.csv')

df_carrito['FechaAgregado'] = pd.to_datetime(df_carrito['FechaAgregado'], errors='coerce')

df_carrito.columns = df_carrito.columns.str.lower()

df_carrito.rename(columns={'usuarioid': 'usuario_id'}, inplace=True)

df_carrito.rename(columns={'productoid': 'producto_id'}, inplace=True)

df_carrito.rename(columns={'fechaagregado': 'fecha_agregado'}, inplace=True)

#eliminar duplicados

df_carrito = df_carrito.drop_duplicates(keep="first")

try:
    df_carrito.to_sql('raw_fact_carrito', con=engine, if_exists='append', index=False)
    print("✅ Datos insertados correctamente.")
except Exception as e:
    print("❌ Error al insertar:")
    print(e)



df_metodos_pago = pd.read_csv('data/9.metodos_pago.csv')

df_metodos_pago['Nombre'] = df_metodos_pago['Nombre'].astype("string")

df_metodos_pago['Descripcion'] = df_metodos_pago['Descripcion'].astype("string")

df_metodos_pago.columns = df_metodos_pago.columns.str.lower()

#eliminar duplicados

df_metodos_pago = df_metodos_pago.drop_duplicates(keep="first")

print(df_metodos_pago.info())

try:
    df_metodos_pago.to_sql('raw_dim_metodos_pago', con=engine, if_exists='append', index=False)
    print("✅ Datos insertados correctamente.")
except Exception as e:
    print("❌ Error al insertar:")
    print(e)



df_ordenes_metodospago = pd.read_csv('data/10.ordenes_metodospago.csv')

df_ordenes_metodospago.columns = df_ordenes_metodospago.columns.str.lower()

df_ordenes_metodospago.rename(columns={'ordenid': 'orden_id'}, inplace=True)

df_ordenes_metodospago.rename(columns={'metodopagoid': 'metodo_pago_id'}, inplace=True)

df_ordenes_metodospago.rename(columns={'montopagado': 'monto_pagado'}, inplace=True)

#eliminar duplicados

df_ordenes_metodospago = df_ordenes_metodospago.drop_duplicates(keep="first")

print(df_ordenes_metodospago.info())

try:
    df_ordenes_metodospago.to_sql('raw_fact_ordenes_metodo_pago', con=engine, if_exists='append', index=False)
    print("✅ Datos insertados correctamente.")
except Exception as e:
    print("❌ Error al insertar:")
    print(e)

df_opiniones = pd.read_csv('data/11.resenas_productos.csv')

df_opiniones['Comentario'] = df_opiniones['Comentario'].astype("string")

df_opiniones['Fecha'] = pd.to_datetime(df_opiniones['Fecha'], errors='coerce')

df_opiniones.columns = df_opiniones.columns.str.lower()

df_opiniones.rename(columns={'usuarioid': 'usuario_id'}, inplace=True)

df_opiniones.rename(columns={'productoid': 'producto_id'}, inplace=True)

#eliminar duplicados

df_opiniones = df_opiniones.drop_duplicates(keep="first")

try:
    df_opiniones.to_sql('raw_fact_resenas_productos', con=engine, if_exists='append', index=False)
    print("✅ Datos insertados correctamente.")
except Exception as e:
    print("❌ Error al insertar:")
    print(e)

df_historial_pagos = pd.read_csv('data/12.historial_pagos.csv')

df_historial_pagos['EstadoPago'] = df_historial_pagos['EstadoPago'].astype("string")

df_historial_pagos['FechaPago'] = pd.to_datetime(df_historial_pagos['FechaPago'], errors='coerce')

df_historial_pagos.columns = df_historial_pagos.columns.str.lower()

df_historial_pagos.rename(columns={'ordenid': 'orden_id'}, inplace=True)

df_historial_pagos.rename(columns={'metodopagoid': 'metodo_pago_id'}, inplace=True)

df_historial_pagos.rename(columns={'fechapago': 'fecha_pago'}, inplace=True)

df_historial_pagos.rename(columns={'estadopago': 'estado_pago'}, inplace=True)

#eliminar duplicados

df_historial_pagos = df_historial_pagos.drop_duplicates(keep="first")

try:
    df_historial_pagos.to_sql('raw_fact_historial_pagos', con=engine, if_exists='append', index=False)
    print("✅ Datos insertados correctamente.")
except Exception as e:
    print("❌ Error al insertar:")
    print(e)


