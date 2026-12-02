FROM maven:3.10.2-amazoncorretto-21@sha256:f5159bcb06d72ae2a2c49ec803c23724706f5626e9b7d50d3c04bd69692bfbac AS build
WORKDIR /app

ADD pom.xml .
ADD src ./src
RUN [ "mvn", "package"]

CMD [ "mvn", "gatling:test"]
