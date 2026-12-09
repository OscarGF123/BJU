FROM python:3.12.3

RUN apt-get update \
    && apt-get install -y default-mysql-client \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /BJU

COPY requirements.txt .

RUN pip install --no-cache -r requirements.txt

COPY . .

EXPOSE 8000:8000

CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]