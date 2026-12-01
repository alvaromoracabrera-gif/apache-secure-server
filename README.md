# Laboratorio Vagrant/Ansible: dns3 y web3

- `dns3`: Vagrant/VirtualBox; hostname DNS interno `ns1.olimpo.test` (192.168.57.10).
- `web3`: Vagrant/VirtualBox; hostname DNS interno `mercurio.olimpo.test` (192.168.57.11).
- `dns.yml` y `web.yml` contienen la configuración Ansible.
- Arranque: `vagrant up dns3` y `vagrant up web3`.
- Si ya están arrancadas: `vagrant provision dns3` y `vagrant provision web3`.

Consulta `INSTRUCCIONES-ANSIBLE.md` para más detalles.

---

# Laboratorio web 2: Sitios virtuales protegidos

## cosas a poner:


una vez hayamos hecho la configuracion del virtualhost (/etc/apache2/sites-available/apolo.olimpo.test) y hayamos modificado los archivos necesarios, tenemos que poner lo siguiente:

```<VirtualHost *:80>

    ServerName apolo.olimpo.test
    DocumentRoot /var/www/apolo.olimpo.test
    DirectoryIndex apolo.html

    <Directory /var/www/apolo.olimpo.test>
        AllowOverride AuthConfig
        Require all granted
    </Directory>

    # Error 403
    ErrorDocument 403 "You do not have permission to access apolo.olimpo.test"

    # Error 404
    ErrorDocument 404 /messages/404.html

    # Logs
    ErrorLog /var/log/apache2/apolo.olimpo.test.error.log
    CustomLog /var/log/apache2/apolo.olimpo.test.access.log combined

</VirtualHost>
```

Lo importante aquí está en el AllowOverride AuthConfig

