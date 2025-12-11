# Docker Services Proxy, Hosts


## Bind File Permissions

### Just for Linux devices
If you want to edit the device IP in the bind config files, first change the document
permissions to your user, and once you've made the change put back the files permissions
to user:group => 100:101 so bind can read and execute the configuration inside the container

* Change bind directory permissions so you can modify the files in **BIND**

        sudo chown -R $USER bind

In the file bind/zones/icloud.local.zone change the IP `192.168.100.44` for your own device IP.

* Put back the permissions so **BIND** can use them
    
        sudo chown -R 100:101 bind


### Configure SQUID certificates

Don't need to change nothing in SQUID.

* Change **SQUID** directory permissions so you can modify the files

        sudo chown -R $USER squid


* Put back the permissions so **SQUID** can use them

        sudo chown -R 31:31 squid


Once you have the container running, extract the CA.der file, which contains the 
necessary certification to access to the SQUID proxy, then in your browser add this
certification. Finally, add the proxy 3128 for http and 4128 for https. Since this
service is running in your local machine, the IP will be your local machine IP. The same
you have defined in the Bind (DNS) service.

    sudo docker cp Squid_Proxy:/etc/squid-cert/CA.der ~/Downloads/squid-ca.der

# Test DNS

Use the following code:
    
    dig @[DNS_SERVER_IP] [DOMAIN_NAME]

    dig @192.168.100.44 www.site1.icloud.local


