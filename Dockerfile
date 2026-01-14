FROM python
RUN apt-get update -y
RUN apt-get install -y python3-pip
RUN pip install flask
COPY tempdir/static/style.css /home/myapp/static/ 
COPY tempdir/templates/index.html /home/myapp/templates/ 
COPY server.py /home/myapp/ 
EXPOSE 8000 
CMD python3 /home/myapp/server.py
