FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    HOME=/home/agent

WORKDIR /app

COPY requirements.txt ./

RUN pip install --no-cache-dir --no-compile -r requirements.txt \
    && groupadd --system --gid 10001 agent \
    && useradd --system --uid 10001 --gid 10001 \
       --no-create-home --home-dir /home/agent agent

COPY --chown=0:0 k8s_agent.py ./

RUN chmod 0444 /app/k8s_agent.py \
    && chmod 0755 /app

USER 10001:10001

CMD ["python", "-u", "k8s_agent.py"]