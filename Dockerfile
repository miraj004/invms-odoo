FROM python:3.11-slim

ENV PYTHONUNBUFFERED=1

# System dependencies
RUN apt-get update && apt-get install -y \
    build-essential \
    libxml2-dev libxslt1-dev \
    libldap2-dev libsasl2-dev \
    libssl-dev libjpeg-dev \
    libpq-dev \
    nodejs npm \
    postgresql-client \
    && rm -rf /var/lib/apt/lists/*

# RTL support (Odoo assets)
RUN npm install -g rtlcss

# Working directory
WORKDIR /opt/odoo

# Copy Odoo source
COPY odoo /opt/odoo

# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Run Odoo
CMD ["python3", "odoo-bin", "-c", "/etc/odoo/odoo.conf"]
