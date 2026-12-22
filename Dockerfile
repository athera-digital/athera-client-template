# Dedicated client image: athera-odoo base + this client's custom addons (odoo/addons).
# Built by CI only when odoo/addons has a module; shared-mode clients run on odoo-shared and need no image.
FROM ghcr.io/athera-digital/athera-odoo:20.0-0.21.0@sha256:0500983d5d5dfd73d686d49429c3855648b5ed94579ccaff41901acc48ee111e

COPY odoo/addons /mnt/extra-addons
COPY odoo/odoo.conf /etc/odoo/odoo.conf
