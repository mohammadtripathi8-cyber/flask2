FROM python:3.11-slim

WORKDIR /app

COPY requirements.txt .
RUN pop install --no-cahe-dir -r requirements.txt

COPY . .
EXPOSE 5500
CMD ["python", "app.py"]
