
external_url 'http://gitlab.com'  # your domain name

nginx['enable'] = true
nginx['listen_https'] = false
nginx['real_ip_trusted_addresses'] = [ '192.168.100.10' ] # the host server ip address
nginx['real_ip_header'] = 'X-Forwarded-For'
nginx['real_ip_recursive'] = 'on'
