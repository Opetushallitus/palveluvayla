FROM maven:3.10.3-amazoncorretto-21@sha256:aa30db02e803c5b4f999a3eff806a5f1a9daffef0a67ba4a5bc617ad52ba205c AS build
WORKDIR /app

ADD pom.xml .
ADD src ./src
RUN [ "mvn", "package"]

CMD [ "mvn", "gatling:test"]
