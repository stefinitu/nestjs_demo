#!/bin/bash
yum update -y
yum install -y docker aws-cli jq postgresql15-server postgresql15
systemctl start docker
systemctl enable docker
postgresql-setup --initdb
systemctl start postgresql
systemctl enable postgresql
aws s3 cp s3://${s3_bucket}/secret.enc /tmp/secret.enc
aws kms decrypt \
--key-id ${kms_key_id} \
--ciphertext-blob fileb:///tmp/secret.enc \
--output text \
--query Plaintext | base64 --decode > /tmp/.env
source /tmp/.env

sed -i 's/localhost/host.docker.internal/g' /tmp/.env

sed -i 's/ident/md5/g' /var/lib/pgsql/data/pg_hba.conf
echo "listen_addresses = '*'" >> /var/lib/pgsql/data/postgresql.conf
echo "host all all 172.17.0.0/16 md5" >> /var/lib/pgsql/data/pg_hba.conf
systemctl restart postgresql
sudo -u postgres psql -c "ALTER USER postgres PASSWORD '$DB_PASS';"
sudo -u postgres psql -c "CREATE DATABASE nestjs OWNER postgres;"
docker pull ${docker_image}
docker run -d -p 3000:3000 --name nestjs-app \
--add-host=host.docker.internal:host-gateway \
--env-file /tmp/.env \
  ${docker_image}