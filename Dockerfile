FROM docker.io/debian

VOLUME /root/.sliver
VOLUME /public

RUN apt-get update
RUN apt-get upgrade -y

RUN apt-get install git build-essential mingw-w64 binutils-mingw-w64 g++-mingw-w64 -y
RUN apt-get install -y wget

RUN wget -O /usr/local/bin/sliver-server "https://github.com/BishopFox/sliver/releases/download/v1.7.3/sliver-server_linux-amd64"

RUN chmod 755 /usr/local/bin/sliver-server

RUN /usr/local/bin/sliver-server unpack --force

EXPOSE 31337/tcp

ENTRYPOINT /usr/local/bin/sliver-server daemon
