FROM ubuntu:latest
RUN apt-get update && apt-get install -y curl wget sudo tar
RUN mkdir -p /usr/local/x-ui
RUN curl -Ls https://raw.githubusercontent.com/vaxilu/x-ui/master/install.sh -o install.sh
RUN sed -i 's/systemctl/echo/g' install.sh
RUN chmod +x install.sh && ./install.sh

ENV PORT=10000
EXPOSE 10000

CMD ["sh", "-c", "/usr/local/x-ui/x-ui setting -username admin -password admin && /usr/local/x-ui/x-ui setting -port 10000 && /usr/local/x-ui/x-ui"]
