# Static site example. Swap for whatever the app needs;
# just keep the port in compose.yaml's loadbalancer label in sync.
FROM nginx:alpine
COPY public/ /usr/share/nginx/html/
