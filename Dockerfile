

FROM --platform=$BUILDPLATFORM alpine:latest AS build

RUN apk add build-base wget clang ncurses-dev

RUN wget --no-verbose https://github.com/cisco/ChezScheme/releases/download/v10.3.0/csv10.3.0.tar.gz \
    && tar -xzf csv10.3.0.tar.gz \
    && cd csv10.3.0 \
    && CC=clang ./configure --disable-x11 \
    && make \
    && make install \
    && cd .. \
    && rm -rf csv10.3.0 csv10.3.0.tar.gz

ENTRYPOINT [ "scheme" ]