# Этап 1: Сборка WAR файла с помощью Maven
FROM maven:3.8.6-openjdk-11 AS builder
WORKDIR /build
# Копируем pom.xml и исходники
COPY pom.xml .
RUN mvn dependency:go-offline
COPY src ./src
# Собираем проект (пропускаем тесты для скорости, если нужно)
RUN mvn clean package -DskipTests

# Этап 2: Финальный образ для запуска
FROM adoptopenjdk/openjdk11:ubi
# Копируем WAR файл из предыдущего этапа
COPY --from=builder /build/target/restaurantVote-1.0-SNAPSHOT.war application.war
# Копируем веб-ресурсы (если нужно)
COPY src/main/webapp .
ENTRYPOINT ["java","-jar","/application.war"]