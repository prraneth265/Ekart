# Stage 1 - Build app using Maven
FROM maven:3.9-eclipse-temurin-17 AS builder
WORKDIR /app
COPY pom.xml .
RUN mvn dependency:go-offline -B
COPY src ./src
RUN mvn clean package -DskipTests

# Stage 2 - Run app with JRE
FROM openjdk:8u151-jdk-alpine3.7
WORKDIR /app
COPY --from=builder /app/target/shopping-cart-0.0.1-SNAPSHOT.jar app.jar
EXPOSE 8070
ENTRYPOINT ["java", "-jar", "app.jar"]  
