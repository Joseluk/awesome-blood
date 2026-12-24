# Where the Projects workflow builds and tests community projects.
FROM ubuntu:24.04

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates clang curl git jq lld make tzdata xz-utils

COPY review.sh /usr/local/bin/review
RUN chmod 755 /usr/local/bin/review && useradd --create-home review
USER review
WORKDIR /home/review

ARG BLOOD_VERSION
# BLOOD_CPU works around https://github.com/anomalyco/blood/issues/82.
# BLOOD_TOOLCHAIN makes the `blood` that review.sh chose ignore the version that a project pins.
ENV BLOOD_VERSION=$BLOOD_VERSION BLOOD_CPU=generic BLOOD_TOOLCHAIN=local PATH=/home/review/.blood/bin:$PATH
RUN curl -fsSLo install.sh "https://raw.githubusercontent.com/anomalyco/blood/v$BLOOD_VERSION/tools/install/install.sh" \
    && sh install.sh
