FROM ubuntu:latest

RUN apt-get update && apt-get install -y \
    nano \
    curl \
    wget \
    git \
    iputils-ping

WORKDIR /app

RUN echo "Listing root directory:" > linux_commands.txt \
    && ls -la / >> linux_commands.txt \
    && echo "\nChecking internet connectivity:" >> linux_commands.txt \
    && ping -c 2 google.com >> linux_commands.txt \
    && echo "\nCurrent date and time:" >> linux_commands.txt \
    && date >> linux_commands.txt \
    && echo "\nSystem info:" >> linux_commands.txt \
    && uname -a >> linux_commands.txt

CMD ["cat", "linux_commands.txt"]


