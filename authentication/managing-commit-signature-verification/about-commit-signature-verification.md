---
title: О проверке сигнатуры коммита
intro: 'Вы можете использовать GPG, SSH, или S/MIME для локальной подписи тегов или коммитов. Эти теги или коммиты помечаются как проверенные на {% data variables.product.github %}, поэтому другие пользователи могут быть уверены, что изменения исходят из надежного источника.'
redirect_from:
  - /articles/about-gpg-commit-and-tag-signatures
  - /articles/about-gpg
  - /articles/about-commit-signature-verification
  - /github/authenticating-to-github/about-commit-signature-verification
  - /github/authenticating-to-github/managing-commit-signature-verification/about-commit-signature-verification
versions:
  fpt: '*'
  ghes: '*'
  ghec: '*'
shortTitle: Commit signature verification
category:
  - Learn about authentication
---

<!-- English Revision: df6ae9ad246a1e3ee697a53ce99271c00b9e50f4 $ -->
<!-- Translated by: Alex Obiniakin <uanr81@gmail.com> -->

## О проверке сигнатуры коммита

Вы можете подписывать коммиты и теги локально, чтобы другие люди были уверены в происхождении внесенных вами изменений. Если коммит или тег имеет криптографически проверяемую подпись GPG, SSH, или S/MIME, {% data variables.product.github %} помечает коммит или тег как {% ifversion fpt or ghec %}"Verified" или "Partially verified."{% else %}"Verified."{% endif %}

![Screenshot of a commit in the commit list for a repository. "Verified" is highlighted with an orange outline.](/assets/images/help/commits/verified-commit.png)

{% ifversion ghes %}
Если у коммита или тега есть подпись, которую невозможно проверить, {% data variables.product.github %} помечает этот коммит или тег как "Unverified."
{% endif %}

Для большинства индивидуальных пользователей GPG или SSH будут лучшим выбором для подписи коммитов. Подписи S/MIME обычно требуются в контексте крупной организации. Подписи SSH проще всего сгенерировать. Вы даже можете загрузить свой существующий ключ аутентификации на {% data variables.product.github %}, чтобы использовать его также в качестве ключа для подписи. Генерация ключа подписи GPG сложнее, чем генерация ключа SSH, но GPG обладает функциями, которых нет у SSH. Ключ GPG может истечь или быть отозван, когда он больше не используется. Подпись GPG может содержать информацию о том, что ключ истек или был отозван.

{% ifversion fpt or ghec %}

В зависимости от того, включен ли режим мониторинга, коммиты и теги имеют следующие статусы проверки. По умолчанию режим мониторинга отключен. Информацию о том, как включить режим мониторинга, смотреть в разделе [AUTOTITLE](/authentication/managing-commit-signature-verification/displaying-verification-statuses-for-all-of-your-commits).

Подписание коммитов (Signing commits) отличается от подтверждения авторства коммита (Signing off on a commit). Дополнительную информацию о подтверждении авторства смотреть в разделе [AUTOTITLE](/repositories/managing-your-repositorys-settings-and-features/managing-repository-settings/managing-the-commit-signoff-policy-for-your-repository).

### Статусы по умолчанию

| Статус         | Описание    |
| -------------- | ----------- |
| **Verified**   | Коммит подписан, и подпись успешно проверена.
| **Unverified** | Коммит подписан, но подтвердить подпись не удалось.
| Нет статуса верификации | Коммит не подписан.

{% endif %}

{% ifversion fpt or ghec or ghes > 3.16 %}

### Постоянная верификация сигнатуры коммита

Независимо от выбранного способа подписи — GPG, SSH или S/MIME — после проверки подписи коммита она остается проверенной в сети репозитория. Смотреть [AUTOTITLE](/repositories/viewing-activity-and-data-for-your-repository/understanding-connections-between-repositories).

Когда сигнатура коммита верифицируется при отправке на {% data variables.product.github %}, рядом с коммитом сохраняется запись о верифкации. Эту запись нельзя редактировать, и она будет сохраняться, обеспечивая проверку подписей с течением времени, даже если ключи подписи меняются, отзываются или если участники покидают организацию.

Запись о проверке включает метку времени, указывающую на завершение проверки. Эта постоянная запись обеспечивает согласованное состояние проверки, предоставляя стабильную историю изменений в репозитории. Вы можете просмотреть эту метку времени, наведя курсор на значок "Verified" на {% data variables.product.github %} или получив доступ к коммиту через REST API, который включает поле `verified_at`. Смотреть [AUTOTITLE](/rest/commits/commits).

Постоянная проверка подписи коммита применяется к новым коммитам, отправленным в {% data variables.product.github %}. Для всех коммитов, созданных до появления этой функции, при следующей проверке подписи коммита в {% data variables.product.github %} будет создана постоянная запись, что поможет обеспечить стабильность и надежность статусов проверки на протяжении всей истории репозитория.

{% ifversion ghes %}

Для получения информации об отключении постоянной проверки подписи коммита, смотреть [AUTOTITLE](/admin/configuring-settings/configuring-user-applications-for-your-enterprise/disabling-persistent-commit-verification).

{% endif %}

#### Записи сохраняются даже после отзыва и истечения срока действия

Постоянная проверка подписи коммита отражает проверенное состояние коммита на момент проверки. Это означает, что если ключ подписи впоследствии будет отозван, истечет срок его действия или иным образом изменен, ранее проверенные коммиты сохранят свой проверенный статус на основе записи, созданной во время первоначальной проверки. {% data variables.product.github %} не будет повторно проверять ранее подписанные коммиты или ретроактивно корректировать их статус проверки в ответ на изменения состояния ключа. Организациям может потребоваться управлять состояниями ключей напрямую в соответствии со своими политиками безопасности, особенно если планируется частая смена или отзыв ключей.

#### Запись верификации ограничена сетью репозиториев

Запись о подтверждении сохраняется во всей сети репозиториев, это означает, что если тот же коммит снова отправляется в тот же репозиторий или в любой из его форков, существующая запись о подтверждении используется повторно. Это позволяет {% data variables.product.github %} поддерживать согласованный статус подтверждения во всех связанных репозиториях без повторной проверки коммита каждый раз, когда он появляется в сети. Такая стабильность обеспечивает единое и надежное представление подлинности коммита для всех его экземпляров в сети репозиториев.

{% endif %}

### Верификация сигнатуры для перебазирования и слияния

{% data reusables.pull_requests.rebase_and_merge_verification %}

{% data reusables.pull_requests.rebase_and_merge_verification_2 %}

Для детальной информации, смотреть [AUTOTITLE](/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/about-merge-methods-on-github#rebasing-and-merging-your-commits).

{% ifversion fpt or ghec %}

### Статусы с включенным режимом бдительности

{% data reusables.identity-and-permissions.vigilant-mode-verification-statuses %}

{% endif %}

Администраторы репозитория могут принудительно устанавливать обязательное подписание коммитов для ветки, чтобы блокировать все коммиты, которые не подписаны и не проверены. Для получения дополнительной информации смотреть раздел [AUTOTITLE](/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches#require-signed-commits).

{% data reusables.identity-and-permissions.verification-status-check %}

{% ifversion ghes %}Если администратор сайта включил подписание коммитов через веб-интерфейс, {% data variables.product.github %} автоматически используется GPG. Коммиты проверенные на {% data variables.product.github %} будт иметь статус верифицировано. Вы можете проверить подпись локально, используя открытый ключ, доступный по адресу `https://HOSTNAME/web-flow.gpg`. Для детальной информации смотреть [AUTOTITLE](/admin/configuration/configuring-your-enterprise/configuring-web-commit-signing).
{% else %}{% data variables.product.prodname_dotcom %} автоматически использует GPG для подписи коммитов, которые вы делаете через веб-интерфейс. Коммиты, подписанные {% data variables.product.prodname_dotcom %} будут иметь статус "проверено". Вы можете проверить подпись локально, используя открытый ключ, доступный по адресу https://github.com/web-flow.gpg.

При желании вы можете включить GPG-подпись для коммитов, которые вы делаете в {% data variables.product.prodname_github_codespaces %}. Для получения дополнительной информации о включении GPG-проверки для ваших кодовых пространств смотреть [AUTOTITLE](/codespaces/managing-your-codespaces/managing-gpg-verification-for-github-codespaces).{% endif %}

## GPG верификация сигнатуры коммита

Вы можете использовать GPG для подписи коммитов с помощью ключа GPG, который вы генерируете самостоятельно.

{% data variables.product.github %} использует библиотеки OpenPGP для подтверждения того, что ваши локально подписанные коммиты и теги криптографически проверяемы с помощью открытого ключа, который вы добавили в свою учетную запись на {% data variables.location.product_location %}.

Чтобы подписывать коммиты с помощью GPG и проверять их на {% data variables.product.github %}, выполнить следующие шаги:

1. [Проверить наличие существующих ключей GPG](/authentication/managing-commit-signature-verification/checking-for-existing-gpg-keys)
1. [Создать новый ключ GPG](/authentication/managing-commit-signature-verification/generating-a-new-gpg-key)
1. [Добавить ключ GPG в свою учетную запись GitHub](/authentication/managing-commit-signature-verification/adding-a-gpg-key-to-your-github-account)
1. [Сообщить Git о своем ключе подписи](/authentication/managing-commit-signature-verification/telling-git-about-your-signing-key)
1. [Подписать коммиты](/authentication/managing-commit-signature-verification/signing-commits)
1. [Подписать теги](/authentication/managing-commit-signature-verification/signing-tags)

## SSH верификация сигнатуры коммита

Вы можете использовать SSH для подписи коммитов с помощью сгенерированного вами самостоятельно ключа SSH. Для получения дополнительной информации смотреть [справочную документацию Git](https://git-scm.com/docs/git-config#Documentation/git-config.txt-usersigningKey) для `user.Signingkey`. Если вы уже используете ключ SSH для аутентификации в {% data variables.product.github %},
вы также можете загрузить тот же ключ снова для использования в качестве ключа подписи. Количество ключей подписи, которые вы можете добавить в свою учетную запись, не ограничено.

{% data variables.product.github %} использует [ssh_data](https://github.com/github/ssh_data), библиотеку Ruby с открытым исходным кодом, для подтверждения того, что ваши локально подписанные коммиты и теги криптографически проверяемы с помощью открытого ключа, который вы добавили в свою учетную запись на  {% data variables.location.product_location %}.

{% data reusables.gpg.ssh-git-version %}

Чтобы подписывать коммиты с помощью SSH и проверять их на {% data variables.product.github %}, выполнить следующие шаги:

1. [Проверить наличие существующих ключей SSH](/authentication/connecting-to-github-with-ssh/checking-for-existing-ssh-keys)
1. [Создать новый ключ SSH](/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent)
1. [Добавить ключ подписи SSH в свою учетную запись GitHub.](/authentication/connecting-to-github-with-ssh/adding-a-new-ssh-key-to-your-github-account)
1. [Сообщить Git о своем ключе подписи](/authentication/managing-commit-signature-verification/telling-git-about-your-signing-key)
1. [Подписать коммиты](/authentication/managing-commit-signature-verification/signing-commits)
1. [Подписать теги](/authentication/managing-commit-signature-verification/signing-tags)

## S/MIME верификация сигнатуры коммита

Вы можете использовать S/MIME для подписи коммитов с помощью ключа X.509, выданного вашей организацией.

{% data variables.product.github %} используется [Debian пакет ca-certificates](https://packages.debian.org/bullseye/ca-certificates), то же самое хранилище доверенных сертификатов, что и браузеры Mozilla, для подтверждения того, что ваши локально подписанные коммиты и теги криптографически проверяемы с помощью открытого ключа в доверенном корневом сертификате.

{% data reusables.gpg.smime-git-version %}

Чтобы подписывать коммиты с использованием S/MIME и проверять их на {% data variables.product.github %}, выполнить следующие шаги:

1. [Сообщить Git о своем ключе подписи](/authentication/managing-commit-signature-verification/telling-git-about-your-signing-key)
1. [Подписать коммиты](/authentication/managing-commit-signature-verification/signing-commits)
1. [Подписать теги](/authentication/managing-commit-signature-verification/signing-tags)

Вам не нужно загружать свой открытый ключ на {% data variables.product.github %}.

{% ifversion fpt or ghec %}

## Верификация сигнатуры для ботов

Организации и {% data variables.product.prodname_github_apps %} требующие подписания коммитов, могут использовать ботов для подписи коммитов. Если коммит или тег имеет криптографически проверяемую подпись бота, {% data variables.product.github %} помечает коммит или тег как верифицированный.

Проверка подписи для ботов будет работать только в том случае, если запрос проверен и аутентифицирован как {% data variables.product.prodname_github_app %} или ботом не содержит пользовательской информации об авторе, пользовательской информации о коммитах и ​​пользовательской информации о подписи, например, API коммитов.
{% endif %}

## Дальнейшее чтение

* [AUTOTITLE](/authentication/managing-commit-signature-verification/signing-commits)
* [AUTOTITLE](/authentication/managing-commit-signature-verification/signing-tags)
* [AUTOTITLE](/authentication/troubleshooting-commit-signature-verification)
