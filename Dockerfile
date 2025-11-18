# 1단계: 빌드
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /workspace

COPY pom.xml .
COPY src ./src

# 테스트는 GitHub Actions에서 돌릴 거라 여기선 skip
RUN mvn -B -DskipTests package

# 2단계: 실행 이미지
FROM eclipse-temurin:17-jre-alpine
WORKDIR /app

# target 폴더에 생긴 JAR 복사 (SNAPSHOT이라 와일드카드)
COPY --from=build /workspace/target/*SNAPSHOT.jar app.jar

EXPOSE 8080
ENTRYPOINT ["java", "-jar", "/app/app.jar"]