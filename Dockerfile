# Zied App - Dockerfile (Java 17 / Spring Boot)
# Build multi-étapes pour une image d'exécution légère

FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app

# Copier le pom en premier pour profiter du cache Docker
COPY app/pom.xml .
COPY app/src ./src

RUN mvn -q -DskipTests clean package

FROM eclipse-temurin:17-jre
WORKDIR /app

COPY --from=build /app/target/*.jar app.jar

EXPOSE 8080
ENTRYPOINT ["java","-jar","app.jar"]
