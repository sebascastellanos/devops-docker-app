FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1

WORKDIR /app
COPY app/requirements.txt /app/requirements.txt
RUN pip install -r /app/requirements.txt

# copia el código
COPY app /app/app

EXPOSE 8080
# gunicorn: módulo.app
CMD ["gunicorn", "-w", "2", "-b", "0.0.0.0:8080", "app.main:app"]
