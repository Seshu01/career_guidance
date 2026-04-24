FROM eclipse-temurin:17-jdk AS build
WORKDIR /app

COPY .mvn/ .mvn
COPY mvnw .
COPY mvnw.cmd .
COPY pom.xml .
RUN chmod +x mvnw && ./mvnw dependency:go-offline

COPY src/ src/
RUN ./mvnw clean package -DskipTests

FROM eclipse-temurin:17-jre
WORKDIR /app

ENV PORT=8080
ENV FILE_UPLOAD_DIR=/app/uploads

COPY --from=build /app/target/Modern_career_guidance-0.0.1-SNAPSHOT.jar app.jar

EXPOSE 8080

RUN mkdir -p /app/uploads

ENTRYPOINT ["java", "-jar", "/app/app.jar"]
