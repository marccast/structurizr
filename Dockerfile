FROM eclipse-temurin:21-alpine AS builder

RUN apk add --no-cache git

WORKDIR /build
RUN git clone https://github.com/structurizr/structurizr.git .
RUN ./mvnw -Dmaven.test.skip=true package

FROM eclipse-temurin:21-jre-alpine

ENV PORT=8080

COPY --from=builder /build/structurizr-application/target/structurizr-*.war /usr/local/structurizr.war
COPY --from=builder /build/structurizr-themes /usr/local/structurizr-themes

EXPOSE ${PORT}

WORKDIR /usr/local/structurizr

ENTRYPOINT ["java", "-Dserver.port=8080", "--enable-native-access=ALL-UNNAMED", "-jar", "/usr/local/structurizr.war"]
