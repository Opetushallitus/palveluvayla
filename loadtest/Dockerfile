FROM maven:3.10.2-amazoncorretto-21@sha256:11d4de2b739e31cae146ac829506f4b9cc38f9fac8ff8d6c98bf2dc9eee22a1e AS build
WORKDIR /app

ADD pom.xml .
ADD src ./src
RUN [ "mvn", "package"]

CMD [ "mvn", "gatling:test"]
