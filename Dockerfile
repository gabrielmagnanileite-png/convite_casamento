FROM nginx:alpine

# Remove default nginx page
RUN rm -rf /usr/share/nginx/html/*

# Copy static invitation files
COPY index.html /usr/share/nginx/html/index.html
COPY presentes.html /usr/share/nginx/html/presentes.html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
