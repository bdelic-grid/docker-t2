FROM eclipse-temurin:25.0.5.1_2-jdk-noble as builder

WORKDIR /app

COPY ["build.gradle", "settings.gradle", "gradlew", "./"]
COPY gradle gradle
RUN chmod +x gradlew
RUN ./gradlew downloadRepos

COPY . .
RUN chmod +x gradlew
RUN ./gradlew installDist


FROM eclipse-temurin:25.0.5.1_2-jre-alpine

WORKDIR /app

COPY --from=builder /app/build/install/hipstershop .

EXPOSE 9555

ENTRYPOINT ["/app/bin/AdService"]
