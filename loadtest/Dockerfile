FROM maven:3.10.2-amazoncorretto-21@sha256:42d2cf0ecd88292708c764d43f9355da1b3b451b06038f3dc4cb22a97a712d28 AS build
WORKDIR /app

ADD pom.xml .
ADD src ./src
RUN [ "mvn", "package"]

CMD [ "mvn", "gatling:test"]
