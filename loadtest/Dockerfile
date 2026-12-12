FROM maven:3.10.2-amazoncorretto-21@sha256:bcfd896a785c45e68a2d5722270b085ea7b62999ddd0fb43e791fbba76de259f AS build
WORKDIR /app

ADD pom.xml .
ADD src ./src
RUN [ "mvn", "package"]

CMD [ "mvn", "gatling:test"]
