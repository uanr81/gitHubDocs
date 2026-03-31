---
title: Проверка наличия существующих ключей GPG
intro: 'Перед созданием ключа GPG вы можете проверить, есть ли у вас уже существующие ключи GPG.'
redirect_from:
  - /articles/checking-for-existing-gpg-keys
  - /github/authenticating-to-github/checking-for-existing-gpg-keys
  - /github/authenticating-to-github/managing-commit-signature-verification/checking-for-existing-gpg-keys
versions:
  fpt: '*'
  ghes: '*'
  ghec: '*'
shortTitle: Existing GPG keys
category:
  - Sign your commits
---

<!-- English Revision: 6d49c9868dca7736f18000abe787c973731d155b $ -->
<!-- Translated by: Alex Obiniakin <uanr81@gmail.com> -->

{% data reusables.gpg.supported-gpg-key-algorithms %}

> [!NOTE]
> GPG не устанавливается по умолчанию в macOS или Windows.  Чтобы установить инструменты командной строки GPG, смотреть [страницу загрузок GnuPG](https://www.gnupg.org/download/).

{% data reusables.command_line.open_the_multi_os_terminal %}
{% data reusables.gpg.list-keys-with-note %}
1. Провереть вывод команды, чтобы узнать, есть ли у вас пара ключей GPG.
    * Если пар ключей GPG нет или вы не хотите использовать какие-либо доступные для подписи коммитов и тегов, то [создайте новый ключ GPG](/authentication/managing-commit-signature-verification/generating-a-new-gpg-key).
    * Если существует пара ключей GPG и вы хотите использовать ее для подписи коммитов и тегов, вы можете отобразить открытый ключ с помощью следующей команды, подставить идентификатор ключа GPG, который вы хотите использовать.  В этом примере идентификатор ключа GPG равен `3AA5C34371567BD2`:

      ```shell
      $ gpg --armor --export 3AA5C34371567BD2
      # Prints the GPG public key, in ASCII armor format
      ```

        Рассмотреть возможность экспорта ключей с опцией `--export-options export-minimal`, что может предотвратить неправильное чтение ключей, содержащих устаревшие поля.

      Также возможно [добавить свой ключ GPG в свою учетную запись GitHub](/authentication/managing-commit-signature-verification/adding-a-gpg-key-to-your-github-account).

## Дальнейшее чтение

* [AUTOTITLE](/authentication/managing-commit-signature-verification/generating-a-new-gpg-key)
* [AUTOTITLE](/authentication/managing-commit-signature-verification/adding-a-gpg-key-to-your-github-account)
* [AUTOTITLE](/authentication/managing-commit-signature-verification/telling-git-about-your-signing-key)
* [AUTOTITLE](/authentication/managing-commit-signature-verification/associating-an-email-with-your-gpg-key)
* [AUTOTITLE](/authentication/managing-commit-signature-verification/signing-commits)
* [AUTOTITLE](/authentication/managing-commit-signature-verification/signing-tags)
