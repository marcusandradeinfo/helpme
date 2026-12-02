FROM python:3.11-slim

WORKDIR /app

COPY . .

RUN pip install --upgrade pip
RUN pip install -r requirements.txt

EXPOSE 8005

CMD ["gunicorn", "app.wsgi:application", "--bind", "0.0.0.0:8005"]