
FROM python:3.10

WORKDIR /app

# ✅ Upgrade pip & set timeout so Docker doesn't break
RUN pip install --upgrade pip \
    && pip config set global.timeout 120 \
    && pip config set global.retries 20

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

EXPOSE 8000

CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]

FROM python:3.10

WORKDIR /app

# ✅ Upgrade pip & set timeout so Docker doesn't break
RUN pip install --upgrade pip \
    && pip config set global.timeout 120 \
    && pip config set global.retries 20

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

EXPOSE 8000

CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]

