---
title: Генерация нового ключа GPG
intro: 'Если у вас нет существующего ключа GPG, вы можете сгенерировать новый ключ GPG для подписи коммитов и тегов.'
redirect_from:
  - /articles/generating-a-new-gpg-key
  - /github/authenticating-to-github/generating-a-new-gpg-key
  - /github/authenticating-to-github/managing-commit-signature-verification/generating-a-new-gpg-key
versions:
  fpt: '*'
  ghes: '*'
  ghec: '*'
category:
  - Sign your commits
---

<!-- English Revision: fd8fb8a66540d5b0099a932e53696af0df093edf $ -->
<!-- Translated by: Alex Obiniakin <uanr81@gmail.com> -->

{% data reusables.gpg.supported-gpg-key-algorithms %}

## Генерация ключа GPG

> [!NOTE]
> Перед генерацией нового ключа GPG убедитесь, что вы подтвердили свой адрес электронной почты. Если вы не подтвердили свой адрес электронной почты, вы не сможете подписывать коммиты и теги с помощью GPG.{% ifversion fpt or ghec %} Для детальной информации смотреть [AUTOTITLE](/account-and-profile/setting-up-and-managing-your-personal-account-on-github/managing-email-preferences/verifying-your-email-address).{% endif %}

1. Загрузить и установить [GPG инструменты командной строки](https://www.gnupg.org/download/) для вашей операционной системы. Обычно мы рекомендуем устанавливать последнюю версию для вашей операционной системы.
{% data reusables.command_line.open_the_multi_os_terminal %}
1. Сгенерировать ключевую пару GPG. Поскольку существует несколько версий GPG, вам может потребоваться обратиться к соответствующей [_справочной странице_](https://en.wikipedia.org/wiki/Man_page) чтобы найти подходящую команду для генерации ключей.
    * Если у вас версия 2.1.17 или выше, вставьте текст ниже, чтобы сгенерировать пару ключей GPG.

      ```shell copy
      gpg --full-generate-key
      ```

    * Если у вас установлена ​​версия выше 2.1.17, команда `gpg --full-generate-key` не будет работать. Вставьте текст ниже и перейдите к шагу 6.

      ```shell copy
      gpg --default-new-key-algo rsa4096 --gen-key
      ```

1. В появившемся приглашении указать тип ключа или нажать `Enter`, чтобы принять значение по умолчанию.
1. В приглашенни командной строки указать желаемый размер ключа или нажать `Enter`, чтобы принять значение по умолчанию.
1. Ввести срок действия ключа. Нажать `Enter`, чтобы выбрать значение по умолчанию, указывающее на то, что срок действия ключа не истекает. Если вам не требуется дата истечения срока действия, мы рекомендуем принять это значение по умолчанию.
1. Убедиться, что ваш выбор верен.
1. Ввести данные своего ID идентификатора пользователя.

   > [!NOTE]
   > Когда вас попросят ввести адрес электронной почты, убедитесь, что вы вводите подтвержденный адрес электронной почты вашей учетной записи GitHub. {% data reusables.gpg.private-email %} {% ifversion fpt or ghec %} Для детальной информации смотреть [AUTOTITLE](/account-and-profile/setting-up-and-managing-your-personal-account-on-github/managing-email-preferences/verifying-your-email-address) и [AUTOTITLE](/account-and-profile/setting-up-and-managing-your-personal-account-on-github/managing-email-preferences/setting-your-commit-email-address).{% endif %}

1. Ввести парольную фразу.
{% data reusables.gpg.list-keys-with-note %}
{% data reusables.gpg.copy-gpg-key-id %}
1. Вставить текст ниже, заменить идентификатор ключа GPG, который вы хотите использовать. В этом примере идентификатор ключа GPG равен `3AA5C34371567BD2`:

   ```shell copy
   gpg --armor --export 3AA5C34371567BD2
   # Prints the GPG key ID, in ASCII armor format
   ```

1. Скопировать ваш GPG ключ, начинать с `-----BEGIN PGP PUBLIC KEY BLOCK-----` и до (включительно) `-----END PGP PUBLIC KEY BLOCK-----`.
1. [Добавить GPG ключ к вашей учётной записи GitHub](/authentication/managing-commit-signature-verification/adding-a-gpg-key-to-your-github-account).

## Дальнейшее чтение

* [AUTOTITLE](/authentication/managing-commit-signature-verification/checking-for-existing-gpg-keys)
* [AUTOTITLE](/authentication/managing-commit-signature-verification/adding-a-gpg-key-to-your-github-account)
* [AUTOTITLE](/authentication/managing-commit-signature-verification/telling-git-about-your-signing-key)
* [AUTOTITLE](/authentication/managing-commit-signature-verification/associating-an-email-with-your-gpg-key)
* [AUTOTITLE](/authentication/managing-commit-signature-verification/signing-commits)
* [AUTOTITLE](/authentication/managing-commit-signature-verification/signing-tags)
