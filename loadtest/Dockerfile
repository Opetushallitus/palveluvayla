FROM maven:3.10.3-amazoncorretto-21@sha256:f4b8761050882c5a4b252503f8ad834d53b9f8f4954da0ff21ff60ca5507f4f6 AS build
WORKDIR /app

ADD pom.xml .
ADD src ./src
RUN [ "mvn", "package"]

CMD [ "mvn", "gatling:test"]
