# Imagen base oficial de Python
FROM python:3.10-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

# Inicializar DB y luego arrancar Flask
CMD ["sh", "-c", "python create_db.py && flask run --host=0.0.0.0 --port=5000"]
