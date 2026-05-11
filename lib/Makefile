MAVEN_BIN ?= mvn


all: moveJAR

check:
	if [ -d ./symAL ]; then \
        git -C symAL pull; \
    else \
        git clone git@github.com:jparsert/symAL.git; \
    fi


build: check
	$(MAVEN_BIN) -f symAL/models/pom.xml package -DskipTests

moveJAR: build
	mv symAL/models/target/models-1.0.jar learning.jar
