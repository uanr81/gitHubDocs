---
title: Добавление ключа GPG в вашу учетную запись GitHub
intro: 'Чтобы настроить свою учетную запись на {% data variables.product.github %} для использования нового (или существующего) ключа GPG, вам также потребуется добавить этот ключ в свою учетную запись.'
redirect_from:
  - /articles/adding-a-gpg-key-to-your-github-account
  - /github/authenticating-to-github/adding-a-new-gpg-key-to-your-github-account
  - /github/authenticating-to-github/managing-commit-signature-verification/adding-a-new-gpg-key-to-your-github-account
  - /articles/updating-an-expired-gpg-key
  - /authentication/troubleshooting-commit-signature-verification/updating-an-expired-gpg-key
  - /github/authenticating-to-github/updating-an-expired-gpg-key
  - /github/authenticating-to-github/troubleshooting-commit-signature-verification/updating-an-expired-gpg-key
  - /authentication/managing-commit-signature-verification/adding-a-new-gpg-key-to-your-github-account
versions:
  fpt: '*'
  ghes: '*'
  ghec: '*'
shortTitle: Add a GPG key
category:
  - Sign your commits
---

<!-- English Revision: 6a23288617573db2c495e2e7477b970d300cdea0 $ -->
<!-- Translated by: Alex Obiniakin <uanr81@gmail.com> -->


## О добавлении ключей GPG в вашу учетную запись

Чтобы подписывать коммиты, связанные с вашей учетной записью на {% data variables.product.github %}, вы можете добавить открытый ключ GPG к своей личной учетной записи. Прежде чем добавлять ключ, следует проверить наличие существующих ключей. Если вы не найдете существующих ключей, вы можете сгенерировать и скопировать новый ключ. Для получения дополнительной информации смотреть разделы [AUTOTITLE](/authentication/managing-commit-signature-verification/checking-for-existing-gpg-keys) и [AUTOTITLE](/authentication/managing-commit-signature-verification/generating-a-new-gpg-key).

Вы можете добавить несколько открытых ключей к своей учетной записи на {% data variables.product.github %}. Коммиты, подписанные любым из соответствующих закрытых ключей, будут отображаться как подтвержденные. {% ifversion persistent-commit-verification %}После проверки коммита любые коммиты, подписанные соответствующим закрытым ключом, будут продолжать отображаться как проверенные, даже если открытый ключ будет удален.{% else %}Если вы удалите открытый ключ, любые коммиты, подписанные соответствующим закрытым ключом, больше не будут отображаться как проверенные.{% endif %}

![Screenshot of a list of commits. One commit is marked as "Verified." A dropdown shows the commit was signed and when it was signed.](/assets/images/help/settings/verified-persistent-commit.png)

Чтобы проверить как можно больше ваших коммитов, вы можете добавить просроченные и отозванные ключи. Если ключ соответствует всем остальным требованиям проверки, коммиты, которые ранее были подписаны любым из соответствующих закрытых ключей, будут отображаться как проверенные и указывать, что их ключ подписи просрочен или отозван.

{% data reusables.gpg.supported-gpg-key-algorithms %}

При проверке подписи, {% data variables.product.github %} извлекает подпись и пытается проанализировать её идентификатор ключа. Затем идентификатор ключа сопоставляется с ключами, добавленными в {% data variables.product.github %}. Пока в {% data variables.product.github %} не будет добавлен соответствующий ключ GPG, проверка ваших подписей будет невозможна.

## Добавление GPG ключа

{% data reusables.user-settings.access_settings %}
{% data reusables.user-settings.ssh %}
1. Рядом с заголовком "GPG keys" нажать **New GPG key**.
1. В поле "Title", ввести название для вашего GPG ключа.
1. В поле "Key", вставить ключ GPG, который вы скопировали при [генерации вашего GPG ключа](/authentication/managing-commit-signature-verification/generating-a-new-gpg-key).
1. Нажать **Add GPG key**.
1. При появлении запроса пройдите аутентификацию в своей учетной записи {% data variables.product.prodname_dotcom %} для подтверждения действия.

## Дальнейшее чтение

* [AUTOTITLE](/authentication/managing-commit-signature-verification/checking-for-existing-gpg-keys)
* [AUTOTITLE](/authentication/managing-commit-signature-verification/generating-a-new-gpg-key)
* [AUTOTITLE](/authentication/managing-commit-signature-verification/telling-git-about-your-signing-key)
* [AUTOTITLE](/authentication/managing-commit-signature-verification/associating-an-email-with-your-gpg-key)
* [AUTOTITLE](/authentication/managing-commit-signature-verification/signing-commits)
* [AUTOTITLE](/authentication/managing-commit-signature-verification/about-commit-signature-verification)
