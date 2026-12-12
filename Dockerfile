# ---------- Etapa 1: compilar el .jar ----------
FROM eclipse-temurin:25-jdk AS build
WORKDIR /app

# Primero el wrapper y el pom, para aprovechar la cache de dependencias
COPY .mvn .mvn
COPY mvnw pom.xml ./
RUN chmod +x mvnw && ./mvnw -B -q dependency:go-offline

# Luego el codigo fuente. Los tests se saltan porque contextLoads necesita una base de datos
COPY src src
RUN ./mvnw -B -q package -DskipTests

# ---------- Etapa 2: imagen liviana solo para ejecutar ----------
FROM eclipse-temurin:25-jre
WORKDIR /app

COPY --from=build /app/target/*.jar app.jar

EXPOSE 8080

# MaxRAMPercentage ayuda a no pasarse de la memoria del plan gratuito de Render
ENTRYPOINT ["java", "-XX:MaxRAMPercentage=75.0", "-jar", "app.jar"]
