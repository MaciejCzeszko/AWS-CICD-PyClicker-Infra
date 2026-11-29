#!/bin/bash
set -e
yum install -y git python3-pip
git clone https://github.com/MaciejCzeszko/AWS-CICD-PyClicker-Infra /opt/pyclicker
cd /opt/pyclicker
pip3 install -r requirements.txt

cat > /etc/pyclicker.env <<EOF
DATABASE_URL=postgresql+psycopg2://${db_username}:${db_password}@${db_endpoint}:5432/${db_name}
EOF
chmod 600 /etc/pyclicker.env

set -a; source /etc/pyclicker.env; set +a
alembic upgrade head

cat > /etc/systemd/system/pyclicker.service <<EOF
[Unit]
Description=PyClicker
After=network.target
[Service]
WorkingDirectory=/opt/pyclicker
EnvironmentFile=/etc/pyclicker.env
ExecStart=/usr/bin/python3 -m uvicorn app.main:app --host 0.0.0.0 --port 8000
Restart=always
[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable --now pyclicker