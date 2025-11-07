FROM openjdk:8-jre
ADD target/springboot-link-admin-0.0.1.jar app.jar 
RUN bash -c 'touch /app.jar'
ENTRYPOINT ["java","-jar","/app.jar"]

