FROM maven:3.10.2-amazoncorretto-21@sha256:e39b63aa31f804ee9e050b94eaef9cff763b13f7cfb0764e90519138af83749f AS build
WORKDIR /app

ADD pom.xml .
ADD src ./src
RUN [ "mvn", "package"]

CMD [ "mvn", "gatling:test"]
