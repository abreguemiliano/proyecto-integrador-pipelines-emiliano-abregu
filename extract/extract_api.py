import requests
import pandas as pd
from config.db_config import engine  

# Coordenadas de Buenos Aires
latitude = -34.61
longitude = -58.38

# API de Open-Meteo
url = "https://api.open-meteo.com/v1/forecast"
params = {
    "latitude": latitude,
    "longitude": longitude,
    "current": "temperature_2m",
    "timezone": "America/Argentina/Buenos_Aires"
}

response = requests.get(url, params=params)

if response.status_code == 200:
    data = response.json()
    current = data.get("current", {})
    
    # Crear DataFrame con provincia, temperatura y fecha
    df = pd.DataFrame([{
        "provincia": "Buenos Aires",
        "fecha": current.get("time"),
        "temperatura": current.get("temperature_2m")
    }])

    # Guardar en PostgreSQL
    try:
        df.to_sql('raw_clima_simple', con=engine, if_exists='append', index=False)
        print("✅ Datos insertados correctamente en 'raw_clima_simple'.")
    except Exception as e:
        print("❌ Error al insertar:")
        print(e)
else:
    print(f"❌ Error al consumir la API: {response.status_code}")
