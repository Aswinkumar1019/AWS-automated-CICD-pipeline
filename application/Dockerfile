# Use Apache HTTP Server as the base image
FROM httpd:2.4

# Copy the application into the Apache document root
COPY index.html /usr/local/apache2/htdocs/index.html

# Document the container HTTP port
EXPOSE 80

# Run Apache in the foreground
CMD ["httpd-foreground"]
