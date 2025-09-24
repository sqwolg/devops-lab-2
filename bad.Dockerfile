FROM ubuntu:latest

RUN apt-get update
RUN apt-get install -y python3 python3-pip
RUN pip3 install flask

COPY . /app
WORKDIR /app

EXPOSE 5000

CMD ["python", "app.py"]