# Practical 13 – AWS Application Deployment Using Ansible

## Steps Followed
1. Launch an Ubuntu EC2 instance in AWS (`t2.micro` or `t3.micro`) with security group allowing SSH (`22`) from your IP and HTTP (`80`).
2. Store the `.pem` private key securely (`chmod 400 lab-key.pem`) outside Git.
3. Add the EC2 public IP to an inventory file:
   ```ini
   [ec2_web]
   ec2-node ansible_host=<EC2_PUBLIC_IP> ansible_user=ubuntu ansible_ssh_private_key_file=~/.ssh/lab-key.pem
   ```
4. Verify SSH connectivity:
   ```bash
   ansible ec2_web -i aws-inventory.ini -m ping
   ```
5. Run [`deploy-app.yml`](deploy-app.yml):
   ```bash
   ansible-playbook -i aws-inventory.ini deploy-app.yml
   ```
6. Open `http://<EC2_PUBLIC_IP>/` to confirm the deployed application responds, then terminate the EC2 instance after taking screenshots.
