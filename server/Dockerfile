FROM python:3.15
WORKDIR /server/
COPY ./app/ ./
RUN pip3 install --no-cache-dir -U torch --index-url https://download.pytorch.org/whl/cpu
RUN pip3 install --no-cache-dir -U -r guni/requirements.txt
COPY config.toml ./
ENV STYLEGAN_TOML=config.toml
ARG NUM_WORKERS=4
ENV NUM_WORKERS=${NUM_WORKERS}
EXPOSE 8000
CMD python3 -m gunicorn -c "guni/conf.py" --bind "0.0.0.0:8000" --workers "${NUM_WORKERS}" "main:app"
