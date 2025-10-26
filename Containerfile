LABEL org.opencontainers.image.source=https://github.com/mmuzila/qutebrowser-container
FROM fedora:latest

RUN dnf group install -y development-tools c-development
RUN dnf install -y opencascade-devel assimp-devel wget

RUN dnf install -y qt5-qtbase qt5-qtsvg xcb-util-cursor assimp

RUN dnf history info|tee .dnfhistory

RUN dnf group install -y development-tools c-development
RUN dnf install -y opencascade-devel assimp-devel wget

ENV DISPLAY=:0
RUN groupadd -g 1234 nonroot
RUN useradd -m -g nonroot -u 1234 nonroot
USER nonroot

WORKDIR /build

RUN wget https://github.com/fougue/mayo/archive/refs/heads/master.tar.gz -O mayo.tar.gz
RUN tar xfz mayo.tar.gz

WORKDIR /build
RUN mkdir build-mayo
WORKDIR build-mayo
RUN cmake ../mayo-master -DMayo_BuildPluginAssimp=ON
RUN cmake --build . --config Release

USER root
RUN install -p -m 0755 mayo /usr/local/bin/mayo

USER nonroot
WORKDIR /home/nonroot


ENTRYPOINT ["/usr/local/bin/mayo"]
