FROM python:3.12-slim

WORKDIR /app
RUN addgroup --system app && adduser --system --ingroup app app
COPY application/requirements.txt ./requirements.txt
RUN pip install --no-cache-dir -r requirements.txt
COPY application/ ./application/
RUN chown -R app:app /app
USER app

ENV APP_ENV=local APP_PORT=5000
EXPOSE 5000
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 CMD python -c "import urllib.request; urllib.request.urlopen('http://127.0.0.1:5000/health')" || exit 1
CMD ["python", "application/app.py"]
