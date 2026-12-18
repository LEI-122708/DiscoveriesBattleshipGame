# Etapa 1: compilação e empacotamento com Maven (Java 17)
FROM --platform=$BUILDPLATFORM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn clean package dependency:copy-dependencies -DincludeScope=runtime -DoutputDirectory=target/lib -B

# Etapa 2: imagem final leve apenas com JRE 17
FROM eclipse-temurin:17-jre
WORKDIR /app
COPY --from=build /app/target/Battleship-1.0-SNAPSHOT.jar app.jar
COPY --from=build /app/target/lib ./lib
ENTRYPOINT ["java", "-cp", "app.jar:lib/*", "iscteiul.ista.App"]