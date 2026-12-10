FROM maven:3.10.2-amazoncorretto-21@sha256:0457f3a98bcfd332c72e9beec2abdf9732ff8f9222154f13501d7b0d4afe99c5 AS build
WORKDIR /app

ADD pom.xml .
ADD src ./src
RUN [ "mvn", "package"]

CMD [ "mvn", "gatling:test"]
