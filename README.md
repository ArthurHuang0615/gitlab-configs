

# GitLab Server Configuration

With the increasing power of consumer CPUs, running cloud services for long periods has become relatively expensive. This inspired the idea of setting up a server locally.

This configuration is designed to map a single public IP directly to a server, and use a virtual machine (VM) to host GitLab. This approach allows you to:

- Isolate the usage and environment of the entire server
- Easily back up GitLab or the VM image

## Configuration Files Overview

### 1. `gitlab.rb`
This is the main configuration file for the GitLab instance running inside the VM. Key settings include:
- `external_url`: Sets the domain name for accessing GitLab.
- `nginx['enable']`: Enables the built-in NGINX server in GitLab.
- `nginx['listen_https']`: Disables HTTPS (SSL is handled by the external NGINX proxy).
- `nginx['real_ip_trusted_addresses']`: Specifies the trusted IP address of the host server (where NGINX is running).
- `nginx['real_ip_header']` and `nginx['real_ip_recursive']`: Configure how the real client IP is passed to GitLab.

### 2. `nginx-site-config`
This is the NGINX site configuration for reverse proxying requests to the GitLab VM. Key settings include:
- Defines an upstream to the GitLab server's internal IP.
- Proxies HTTP(S) requests to the GitLab VM, forwarding necessary headers.
- Handles SSL termination using Certbot-managed certificates.
- Redirects HTTP to HTTPS and manages SSL security settings.

This setup allows you to securely expose your GitLab instance to the internet, while keeping the actual GitLab service isolated within a VM for easier management and backup.
