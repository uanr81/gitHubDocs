---
title: Отображение статусов верификации для всех ваших коммитов
shortTitle: Отображение результатов верификации для всех коммитов
intro: Вы можете включить режим бдительности для верификации сигнатуры коммитов, чтобы помечать все ваши коммиты и теги статусом верификации сигнатуры.
versions:
  fpt: '*'
  ghec: '*'
  ghes: '*'
redirect_from:
  - /github/authenticating-to-github/displaying-verification-statuses-for-all-of-your-commits
  - /github/authenticating-to-github/managing-commit-signature-verification/displaying-verification-statuses-for-all-of-your-commits
category:
  - Sign your commits
---

<!-- English Revision: 689db785554b5d8502d682025796114f8c9d1f48 $ -->
<!-- Translated by: Alex Obiniakin <uanr81@gmail.com> -->


## О режиме бдительности

При работе локально на компьютере Git позволяет указывать автора изменений и идентификатор коммитера. Это потенциально может затруднить другим людям уверенность в том, что созданные вами коммиты и теги действительно созданы вами. Для решения этой проблемы вы можете подписывать свои коммиты и теги. Дополнительную информацию смотреть в разделах [AUTOTITLE](/authentication/managing-commit-signature-verification/signing-commits) и [AUTOTITLE](/authentication/managing-commit-signature-verification/signing-tags). {% data variables.product.prodname_dotcom %} помечает подписанные коммиты и теги статусом верификации.

По умолчанию коммиты и теги помечаются как "Verified" если они подписаны ключом GPG, SSH, или S/MIME key успешно прошедшим проверку. Если подпись коммита или тега не может быть проверена {% data variables.product.prodname_dotcom %}, мы помечаем коммит или тег как "Unverified." Во всех остальных случаях статус проверки не отображается.

Однако вы можете повысить уверенность других пользователей в подлинности ваших коммитов и тегов, включив режим проверки в настройках {% data variables.product.prodname_dotcom %}. В режиме проверки все ваши коммиты и теги помечаются одним из трех статусов верификации:

{% data reusables.identity-and-permissions.vigilant-mode-verification-statuses %}

Включать режим бдительности следует только в том случае, если вы подписываете все свои коммиты и теги и используете в качестве адреса электронной почты, подтверждаемого вашей учетной записью {% data variables.product.github %}, адрес электронной почты, используемый для создания коммитов. После включения этого режима все неподписанные коммиты или теги, которые вы создадите локально и отправите в {% data variables.product.github %}, будут помечены как "Unverified."

{% data reusables.identity-and-permissions.verification-status-check %}

## Включение режима бдительности

{% data reusables.user-settings.access_settings %}
{% data reusables.user-settings.ssh %}
1. В разделе "Vigilant mode," выбрать **Помечать неподписанные коммиты как непроверенные (Flag unsigned commits as unverified)**.
