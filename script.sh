#!/bin/bash

# Crear Dockerfile dinámicamente
echo "FROM python" > Dockerfile
echo "RUN apt-get update -y" >> Dockerfile
echo "RUN apt-get install -y python3-pip" >> Dockerfile
echo "RUN pip install flask" >> Dockerfile
echo "COPY tempdir/static/style.css /home/myapp/static/ " >> Dockerfile
echo "COPY tempdir/templates/index.html /home/myapp/templates/ " >> Dockerfile
echo "COPY server.py /home/myapp/ " >> Dockerfile
echo "EXPOSE 8000 " >> Dockerfile
echo "CMD python3 /home/myapp/server.py" >> Dockerfile

# Construir y ejecutar contenedor
docker build -t jenk .
docker run -d -p 8000:8000 --name jenk jenk
docker ps
