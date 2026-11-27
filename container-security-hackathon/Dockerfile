FROM python:3.8.20-slim-bullseye

LABEL maintainer="hackathon@example.invalid"

RUN apt-get update && apt-get install -y --no-install-recommends curl netcat-openssh-server && rm -rf /var/lib/apt/lists/*

WORKDIR /opt/app
COPY application/ /opt/app/
RUN chmod -R 0777 /opt/app

ENV DUMMY_API_TOKEN=DUMMY-CONTAINER-TOKEN-7d8f9a

EXPOSE 8080 22

CMD ["python", "app.py"]
