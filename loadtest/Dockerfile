FROM maven:3.10.3-amazoncorretto-21@sha256:27cf92aa775215544108f37ec0785406c1a76ac124fc3103968824c5953d99c5 AS build
WORKDIR /app

ADD pom.xml .
ADD src ./src
RUN [ "mvn", "package"]

CMD [ "mvn", "gatling:test"]
