FROM ubuntu:16.04

# Install requirements
RUN apt-get update && apt-get install -y --no-install-recommends apt-utils
RUN apt-get install -y \
    build-essential software-properties-common\
    libboost-dev libboost-serialization-dev libssl-dev \
    cmake vim\
    wget \
    make libbz2-dev libexpat1-dev swig python-dev
RUN add-apt-repository -y ppa:ubuntugis/ppa && apt-get -q update
RUN apt-get -y install gdal-bin libgdal-dev
RUN add-apt-repository -y universe && apt-get update \
    && apt-get -y install curl \
    && curl https://bootstrap.pypa.io/get-pip.py --output get-pip.py \
    && python get-pip.py

# Install for web_demo...
RUN python -m pip install flask tornado numpy

# Build c++ program & python binding...
ARG HOME=/fmm
RUN mkdir -p $HOME
COPY . $HOME
WORKDIR $HOME
RUN rm -rf build
RUN mkdir -p build && \
    cd build && \
    cmake .. && \
    make install -j4

EXPOSE 5000

COPY ./example $HOME/example
ENV BASEPATH=$HOME/example/web_demo
ENV CONFIG=stmatch_config_osmnx-daegu.json
ENV SCRIPT=web_demo.py

CMD cd "$BASEPATH" && python "$SCRIPT" -c "$CONFIG"