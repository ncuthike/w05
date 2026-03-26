FROM python:3.11-slim

LABEL maintainer="ncuthike@gmail.com"

ARG ROOT_DIR=/app

ENV ROOT=${ROOT_DIR} \
    PYTHONUNBUFFERED=1 \
    PYTHONIOENCODING=utf-8

WORKDIR ${ROOT_DIR}

COPY requirements.txt ${ROOT_DIR}/requirements.txt

RUN pip3 install -r requirements.txt
RUN mkdir -p "${ROOT_DIR}/src/static/config" && \ 
    mkdir -p "${ROOT_DIR}/src/static/data"

COPY src/ ${ROOT_DIR}/src/

RUN mkdir -p "${ROOT_DIR}/src/static/config" && \
    mkdir -p "${ROOT_DIR}/src/static/data"

CMD ["python", "src/app.py"]