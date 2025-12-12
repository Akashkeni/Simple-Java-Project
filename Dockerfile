# pull a base img which provides all the tools and lib 
FROM eclipse-temurin:17-jdk-alpine

# Create a folder  where the app code will be stored
WORKDIR /app

# copy source code from host machine to the container
COPY src/Main.java /app/Main.java

# Compile the application code
RUN javac Main.java

# Run the Application
# CMD can be overrided
CMD ["java","Main"]



