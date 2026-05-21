#!/bin/bash

# 1. Crear estructura de directorios temporales 
mkdir tempdir
mkdir tempdir/templates
mkdir tempdir/static

# 2. Copiar archivos de la app al directorio temporal 
cp sample_app.py tempdir/.
cp -r templates/* tempdir/templates/.
cp -r static/* tempdir/static/.

# 3. Generar dinámicamente el Dockerfile (Corregido y optimizado) 
# Usamos una versión estable (3.11-slim) para evitar fallos de versiones experimentales 
echo "FROM python:3.11-slim" >> tempdir/Dockerfile

# Desactivamos la barra de progreso (--progress-bar off) para evitar el fallo de hilos (threads) 
echo "RUN pip install --no-cache-dir --progress-bar off flask" >> tempdir/Dockerfile

echo "COPY ./static /home/myapp/static/" >> tempdir/Dockerfile
echo "COPY ./templates /home/myapp/templates/" >> tempdir/Dockerfile
echo "COPY sample_app.py /home/myapp/" >> tempdir/Dockerfile
echo "EXPOSE 8080" >> tempdir/Dockerfile
echo "CMD python3 /home/myapp/sample_app.py" >> tempdir/Dockerfile

# 4. Construir la imagen Docker 
cd tempdir
docker build -t sampleapp .

# 5. Ejecutar el contenedor en segundo plano mapeando el puerto 8080 
docker run -t -d -p 8080:8080 --name samplerunning sampleapp

# 6. Mostrar el estado de los contenedores 
docker ps -a
