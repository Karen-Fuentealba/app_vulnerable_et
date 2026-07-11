# Imagen base oficial de Python
FROM python:3.10-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

# Usar ENTRYPOINT para inicializar la base
ENTRYPOINT ["python", "create_db.py"]

# CMD solo para arrancar Flask
CMD ["python", "vulnerable_flask_app.py"]
