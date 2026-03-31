---
title: Привязка адреса электронной почты к ключу GPG
intro: 'Ваш ключ GPG должен быть связан с подтвержденным адресом электронной почты, совпадающим с вашим именем как разработчика.'
redirect_from:
  - /articles/associating-an-email-with-your-gpg-key
  - /github/authenticating-to-github/associating-an-email-with-your-gpg-key
  - /github/authenticating-to-github/managing-commit-signature-verification/associating-an-email-with-your-gpg-key
versions:
  fpt: '*'
  ghes: '*'
  ghec: '*'
shortTitle: Associate email with GPG key
category:
  - Sign your commits
---

<!-- English Revision: e1f726a9e6ee8f7f244ae116e8f89d212d3caf39 $ -->
<!-- Translated by: Alex Obiniakin <uanr81@gmail.com> -->


Если вы используете ключ GPG, соответствующий вашей личности как автора коммита и подтвержденному адресу электронной почты, связанному с вашей учетной записью на {% data variables.location.product_location %}, то вы можете начать подписывать коммиты и теги.

{% data reusables.command_line.open_the_multi_os_terminal %}
{% data reusables.gpg.list-keys-with-note %}
{% data reusables.gpg.copy-gpg-key-id %}
1. Ввести `gpg --edit-key GPG key ID`, подставить желаемый идентификатор ключа GPG. В следующем примере идентификатор ключа GPG это `3AA5C34371567BD2`:

   ```shell
   gpg --edit-key 3AA5C34371567BD2
   ```

1. Ввести `gpg> adduid`, чтобы добавить данные ID пользователя.

   ```shell
   gpg> adduid
   ```

1. Следовать инструкциям, чтобы указать свое настоящее имя, адрес электронной почты и любые комментарии. Вы можете изменить свои данные, выбрать `N`, `C`, или `E`. {% data reusables.gpg.private-email %} {% ifversion fpt or ghec %} Для детальной информации смотреть [AUTOTITLE](/account-and-profile/setting-up-and-managing-your-personal-account-on-github/managing-email-preferences/setting-your-commit-email-address).{% endif %}

   ```shell
   Real Name: OCTOCAT
   Email address: "octocat@github.com"
   Comment: GITHUB-KEY
   Change (N)ame, (C)omment, (E)mail or (O)kay/(Q)uit?
   ```

1. Ввести `O` для подтверждения вашего выбора.
1. Ввести парольную фразу вашего ключа.
1. Ввести `gpg> save` для сохранения изменений

   ```shell
   gpg> save
   ```

1. Ввести `gpg --armor --export GPG key ID`, подставить в качестве значения желаемый идентификатор ID ключа GPG. В следующем примере идентификатор ключа GPG это `3AA5C34371567BD2`:

   ```shell
   $ gpg --armor --export 3AA5C34371567BD2
   # Prints the GPG key, in ASCII armor format
   ```

1. Загрузить ключь GPG [добавить его в вашу учётную запись GitHub](/authentication/managing-commit-signature-verification/adding-a-gpg-key-to-your-github-account).

## Дальнейшее чтение

* [AUTOTITLE](/authentication/managing-commit-signature-verification/checking-for-existing-gpg-keys)
* [AUTOTITLE](/authentication/managing-commit-signature-verification/generating-a-new-gpg-key)
* [AUTOTITLE](/authentication/troubleshooting-commit-signature-verification/using-a-verified-email-address-in-your-gpg-key)
* [AUTOTITLE](/authentication/managing-commit-signature-verification/adding-a-gpg-key-to-your-github-account)
* [AUTOTITLE](/authentication/managing-commit-signature-verification/signing-commits)
* [AUTOTITLE](/authentication/managing-commit-signature-verification/signing-tags)
