# Multi-stage production Dockerfile for Nihongo Quest Spring Boot backend (Java 25)
FROM eclipse-temurin:25-jdk AS build
WORKDIR /app

# Copy Maven wrapper and pom first for faster cached rebuilds
COPY .mvn/ .mvn/
COPY mvnw pom.xml ./
RUN sed -i 's/\r$//' mvnw && chmod +x mvnw && ./mvnw -q -DskipTests dependency:go-offline

# Copy source and package executable JAR
COPY src ./src
RUN ./mvnw -q -DskipTests package

FROM eclipse-temurin:25-jre AS runtime
WORKDIR /app

# Run as non-root user for container security
RUN useradd --system --create-home appuser
USER appuser

COPY --from=build /app/target/*.jar app.jar

EXPOSE 8080
ENTRYPOINT ["java", "-XX:MaxRAMPercentage=75.0", "-Djava.security.egd=file:/dev/./urandom", "-jar", "app.jar"]
