# Common Dockerfile - one container, three apps, three ports
FROM nginx:alpine

# Remove the default nginx config and use our own
RUN rm /etc/nginx/conf.d/default.conf

# Copy our nginx config
COPY nginx.conf /etc/nginx/nginx.conf

# Copy all three application files
COPY app1/ /usr/share/nginx/app1/
COPY app2/ /usr/share/nginx/app2/
COPY app3/ /usr/share/nginx/app3/

# Expose all three ports
EXPOSE 8080 8081 8082

# Run nginx in the foreground
CMD ["nginx", "-g", "daemon off;"]
