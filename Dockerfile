FROM python:3.11-slim

RUN apt update && apt upgrade -y && apt install -y git

WORKDIR /

COPY app /app

WORKDIR /app

RUN find . -name "requirements.txt" -exec pip install -r {} \;

# needed because of hardcoded paths in Archipelago
RUN mkdir -pv Players

WORKDIR /

COPY entrypoint.sh .
RUN chmod +x entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
