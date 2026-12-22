# Dedicated client image: athera-odoo base + this client's custom addons (odoo/addons).
# Built by CI only when odoo/addons has a module; shared-mode clients run on odoo-shared and need no image.
FROM ghcr.io/athera-digital/athera-odoo:20.0-0.22.2@sha256:2f364056705436a53269afcaa0a36b1641460f9bee34d7d6b06ab8cacb532437

COPY odoo/addons /mnt/extra-addons
COPY odoo/odoo.conf /etc/odoo/odoo.conf
