---
title: Validating your domain settings
intro: Ensure that your domain settings are properly configured before booting up {% data variables.location.product_location %} for the first time.
redirect_from:
  - /enterprise/admin/installation/validating-your-domain-settings
  - /enterprise/admin/configuration/validating-your-domain-settings
  - /admin/configuration/validating-your-domain-settings
  - /admin/configuration/configuring-network-settings/validating-your-domain-settings
versions:
  ghes: '*'
shortTitle: Validate domain settings
contentType: how-tos
category:
  - Install and configure your instance
---

<!-- English Revision: 137981d5a654620a7bcdd3ecca76ff763a52a6d9 $ -->
<!-- Translated by: Alex Obiniakin <uanr81@gmail.com> -->

{% data reusables.enterprise_site_admin_settings.access-settings %}
{% data reusables.enterprise_site_admin_settings.management-console %}
{% data reusables.enterprise_management_console.hostname-menu-item %}
1. To test your appliance's DNS and SSL settings, under "Hostname", click **Test domain settings**.
{% data reusables.enterprise_management_console.test-domain-settings-failure %}
{% data reusables.enterprise_management_console.save-settings %}
