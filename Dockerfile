FROM debian:bullseye

RUN apt-get update -y
RUN apt-get install -y build-essential libeigen3-dev libyaml-dev libfftw3-dev libavcodec-dev libavformat-dev libavutil-dev libswresample-dev libsamplerate0-dev libtag1-dev libchromaprint-dev
RUN apt-get install -y python3-dev python3-numpy-dev python3-numpy python3-yaml python3-six

COPY ./modules/essentia /essentia 
WORKDIR /essentia

RUN python3 waf configure --build-static --with-python --with-cpptests --with-examples --with-vamp
RUN python3 waf install



# FROM python:3.12-slim-trixie
# COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/
#
# COPY . /app
# WORKDIR /app
#
# RUN uv sync

# CMD ["uv", "run", "app.py"]
