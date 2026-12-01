sudo apache2ctl configtest
sudo systemctl reload apache2
sudo htpasswd -cB /etc/apache2/.htpasswd-apolo alumno
sudo chown root:www-data /etc/apache2/.htpasswd-apolo
sudo chmod 640 /etc/apache2/.htpasswd-apolo
echo "Contenido privado de Apolo" | sudo tee /var/www/apolo/html/privado/index.html

#estos son los comandos a realizar en la práctica por orden