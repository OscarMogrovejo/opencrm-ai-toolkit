FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt && useradd -m crm && mkdir /app/data && chown crm /app/data
COPY crm ./crm
USER crm
CMD ["python","-m","uvicorn","crm.api:app","--host","0.0.0.0","--port","8000"]
