# Imagen base oficial de Python
FROM python:3.10-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Instalar sqlite3
RUN apt-get update && apt-get install -y sqlite3

COPY . .

# Inicializar DB y luego arrancar Flask
CMD ["sh", "-c", "python create_db.py && flask --app vulnerable_flask_app.py run --host=0.0.0.0 --port=5000"]
