FROM python:3.10-slim-bullseye

ENV PYTHONUNBUFFERED=1

RUN apt-get update && apt-get install -y libcairo2-dev gcc && rm -rf /var/lib/apt/lists/*

WORKDIR /app/

COPY . .

# Normalize Windows line endings just in case and make executable
RUN sed -i 's/\r$//' /app/entrypoint.sh && chmod +x /app/entrypoint.sh

RUN pip install --no-cache-dir -r requirements.txt

EXPOSE 8080

# Use bash to honor bash-specific options in entrypoint
CMD ["bash", "./entrypoint.sh"]
