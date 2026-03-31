---
title: О версиях документации GitHub
intro: 'Вы можете ознакомиться с документацией, относящейся к продукту {% data variables.product.company_short %}, который вы используете в данный момент.'
versions:
  fpt: '*'
  ghes: '*'
  ghec: '*'
shortTitle: Docs versions
redirect_from:
  - /get-started/learning-about-github/about-versions-of-github-docs
category:
  - Explore GitHub plans and features
---

<!-- English Revision: 93db249784ffd978f0e1925ceb125614e01e84c1 $ -->
<!-- Translated by: Alex Obiniakin <uanr81@gmail.com> -->


## О версиях документации {% data variables.product.prodname_docs %}

{% data variables.product.company_short %} предлагает различные тарифные планы для хранения кода и совместной работы над ним. Доступные вам функции зависят от выбранного вами плана. Для получения дополнительной информации смотреть [AUTOTITLE](/get-started/learning-about-github/githubs-plans).

Этот веб сайт, {% data variables.product.prodname_docs %}, предоставляет документацию для всех тарифных планов {% data variables.product.company_short %}. Если информация, которую вы читаете, относится к нескольким тарифным планам, вы можете выбрать версию документации, которая вам подходит, выбрав текущий используемый вами план.

В верхней части страницы {% data variables.product.prodname_docs %} выберите пункт в выпадающем меню и нажмите на него. Если ширина окна вашего браузера недостаточна для отображения всей панели навигации, возможно, вам потребуется сначала нажать {% octicon "kebab-horizontal" aria-label="Open Menu Bar" %}.

![Screenshot of the header of {% data variables.product.prodname_docs %}. The "Version" dropdown menu is expanded and highlighted with an orange outline.](/assets/images/help/docs/version-picker.png)

> [!NOTE]
> Вы можете попробовать изменить версию прямо сейчас. Вы просматриваете {% ifversion ghes %}a{% else %}the{% endif %} **{% ifversion fpt %}Free, Pro, & Team{% elsif ghec %}{% data variables.product.prodname_ghe_cloud %}{% elsif ghes %}{% data variables.product.prodname_ghe_server %}{% endif %}** версию в этой статье.

## Определение того, какой продукт {% data variables.product.company_short %} вы используете

Вы можете определить, какой тарифный план {% data variables.product.company_short %} вы используете в данный момент, проверив URL-адрес в адресной строке вашего браузера и заголовок веб-сайта {% data variables.product.prodname_dotcom %}, на котором вы находитесь.

Вы можете использовать несколько тарифных планов {% data variables.product.company_short %}. Например, вы можете вносить свой вклад в проекты с открытым исходным кодом на {% data variables.product.prodname_dotcom_the_website %} и совместно работать над кодом на экземпляре {% data variables.product.prodname_ghe_server %} вашего работадателя. В зависимости от задачи, которую вы пытаетесь решить в данный момент, вам может потребоваться просматривать разные версии одной и той же статьи в разное время.

### {% data variables.product.prodname_dotcom_the_website %} планы или {% data variables.product.prodname_ghe_cloud %}

Если вам доступен {% data variables.product.prodname_dotcom %} на https://github.com, используется функциональность Free, Pro, или Team plan, либо {% data variables.product.prodname_ghe_cloud %}.

На {% data variables.product.prodname_dotcom_the_website %} у каждой учетной записи свой тарифный план. Каждая личная учетная запись имеет связанный с ней тарифный план, предоставляющий доступ к определенным функциям, а у каждой организации свой собственный тарифный план. Если ваша личная учетная запись является членом организации на {% data variables.product.prodname_dotcom %}, вы можете иметь доступ к различным функциям при использовании ресурсов, принадлежащих этой организации, по сравнению с использованием ресурсов, принадлежащих вашей личной учетной записи. Для получения дополнительной информации смотреть [AUTOTITLE](/get-started/learning-about-github/types-of-github-accounts).

Если вы не знаете, использует ли организация {% data variables.product.prodname_ghe_cloud %}, обратитесь к владельцу организации. Дополнительную информацию смотреть в разделе [AUTOTITLE](/account-and-profile/setting-up-and-managing-your-personal-account-on-github/managing-your-membership-in-organizations/viewing-peoples-roles-in-an-organization).

### {% data variables.enterprise.data_residency_site %}

Если ваш доступ к {% data variables.product.github %} через поддомен {% data variables.enterprise.data_residency_site %}, например `octocorp.ghe.com`, вы являетесь частью предприятия, использующего {% data variables.enterprise.data_residency %} с размещением данных на собственном сервере. Вам следует использовать версию под названием "{% data variables.product.prodname_ghe_cloud %}" документации {% data variables.product.prodname_docs %}.

Поскольку вы используете {% data variables.enterprise.prodname_managed_user %}, некоторые разделы документации могут к вам не относиться. Смотреть [AUTOTITLE](/enterprise-cloud@latest/admin/managing-iam/understanding-iam-for-enterprises/abilities-and-restrictions-of-managed-user-accounts).

Если в документации вы видите ссылки на "github.com", возможно, вам потребуется заменить их на поддомен вашей компании на {% data variables.enterprise.data_residency_site %}. Например, вы будете выполнять вызовы API к `https://{% data variables.enterprise.data_residency_api %}`, а не к `https://api.github.com`.

### {% data variables.product.prodname_ghe_server %}

Если вы обращаетесь к {% data variables.product.prodname_dotcom %} по URL адресу **отличному от** https://github.com, `https://*.github.us`, или `https://*.ghe.com`, вы используете {% data variables.product.prodname_ghe_server %}. Например, вы можете получить доступ к {% data variables.product.prodname_ghe_server %} по адресу `https://github.YOUR-COMPANY-NAME.com`. Ваши администраторы могут выбрать URL адрес, который не содержит слова "{% data variables.product.company_short %}."

В широкоформатном окне браузера слово "Enterprise" сразу следует за логотипом {% data variables.product.company_short %} в левой части заголовка.

![Screenshot of the header of any page on {% data variables.product.prodname_dotcom %}. The {% data variables.product.prodname_dotcom %} logo and "Enterprise" are highlighted with an orange outline.](/assets/images/help/docs/header-ghes.png)

В нижней части любой страницы вы можете увидеть версию используемого вами {% data variables.product.prodname_ghe_server %}.

![Screenshot of the footer of {% data variables.product.prodname_ghe_server %}. "{% data variables.product.prodname_ghe_server %} 3.7.5" is highlighted with an orange outline.](/assets/images/help/docs/ghes-version-in-footer.png)
