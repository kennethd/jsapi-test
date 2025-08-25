# vim:set syntax=dockerfile:
FROM node:24-trixie-slim AS base

# node images come with 'node' user (HOME=/node); no need to create 'app' user
# installing python to support locust load tester, custom tooling
RUN echo "debconf debconf/frontend select Noninteractive" | debconf-set-selections \
 && apt-get update && apt-get upgrade -y && apt-get install -y apt-utils \
 && apt-get install -y python3.13 python3-venv supervisor nginx \
    curl wget jq less lsof procps htop sed sudo tar unzip vim-tiny \
 && apt-get -y autoremove

# /etc config files created by copying from fresh debian install & modifying
COPY ./docker-files/etc/motd /etc/motd
COPY ./docker-files/etc/supervisor/supervisord.conf /etc/supervisor/
COPY ./docker-files/etc/supervisor/conf.d/nginx.conf /etc/supervisor/conf.d/
COPY ./docker-files/etc/nginx/nginx.conf /etc/nginx/
COPY ./docker-files/etc/nginx/nginx-epoll.conf /etc/nginx/
COPY ./docker-files/etc/nginx/sites-available/default /etc/nginx/sites-available/

FROM base
USER node
WORKDIR /node
ENV DOCKERFILE_VERSION 2025-08-24
# docker volume for persisting profiler data
ENV JSAPI_TEST_DATADIR /node/jsapi-test-data
COPY --chown=node:node ./docker-files/node/.bashrc /node/
COPY --chown=node:node . ./
RUN ls -lAh \
    && mkdir jsapi-test-data \
    && python3 -m venv ./venv3.13 \
    && . ./venv3.13/bin/activate \
    && pip install -r requirements.txt \
    && ls -lAh
CMD ["sudo", "/usr/bin/supervisord", "-c", "/etc/supervisor/supervisord.conf"]
