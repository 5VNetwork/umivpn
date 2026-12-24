// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get node => 'Узел';

  @override
  String get inbound => 'Входящий';

  @override
  String get start => 'Начинать';

  @override
  String get log => 'Бревно';

  @override
  String get logLevel => 'Уровень журнала';

  @override
  String get settings => 'Настройки';

  @override
  String get about => 'О';

  @override
  String get version => 'Версия';

  @override
  String get routing => 'Маршрутизация';

  @override
  String get routingRulesHint => 'Правила проверяются сверху вниз, раньше встроенных правил режима. Куда пойдёт трафик, решает первое совпавшее правило. Перетащите, чтобы изменить порядок.';

  @override
  String get whileList => 'CN';

  @override
  String get gfw => 'ГФВ';

  @override
  String get proxyAll => 'Прокси Все';

  @override
  String get auto => 'Авто';

  @override
  String get systemProxy => 'Системный прокси';

  @override
  String get inputManually => 'Ввод вручную';

  @override
  String get qrCode => 'QR-код';

  @override
  String get addNode => 'Добавить узел';

  @override
  String get photo => 'Фото';

  @override
  String get clipboard => 'Буфер обмена';

  @override
  String get protocol => 'Протокол';

  @override
  String get add => 'Добавлять';

  @override
  String get name => 'Имя';

  @override
  String get domainStrategy => 'Стратегия домена';

  @override
  String get enableMux => 'Включить мультиплексор';

  @override
  String get address => 'Адрес';

  @override
  String get ipOrDomain => 'IP-адрес/домен';

  @override
  String get port => 'Порт';

  @override
  String get nodeSelection => 'Выбор узла';

  @override
  String get server => 'Сервер';

  @override
  String get compass => 'Компас';

  @override
  String get home => 'Дом';

  @override
  String get connecting => 'Подключение';

  @override
  String get connected => 'Подключен';

  @override
  String get changingCountry => 'Смена страны';

  @override
  String get changingInboundMode => 'Смена входящего';

  @override
  String get disconnecting => 'Отключение';

  @override
  String get disconnected => 'Отключен';

  @override
  String get subscription => 'Подписка';

  @override
  String get unknown => 'Неизвестный';

  @override
  String get preparing => 'Подготовка';

  @override
  String get edit => 'Редактировать';

  @override
  String get speedTest => 'Тест скорости';

  @override
  String get speedTestInfo => 'Результат теста скорости не отражает вашу реальную пропускную способность, так как для теста используется всего 1 МБ данных. Фактическая скорость обычно значительно выше. Мы делаем так, чтобы экономить трафик и сократить время теста. Выбирайте локацию с наибольшим значением. Для точного измерения скорости воспользуйтесь сайтом для тестирования скорости.';

  @override
  String get statusTest => 'Тест задержки';

  @override
  String get selfhost => 'Селфхостинг';

  @override
  String get free => 'Бесплатно';

  @override
  String get reconnecting => 'Повторное подключение';

  @override
  String get cancel => 'Отмена';

  @override
  String get save => 'Сохранять';

  @override
  String get password => 'Пароль';

  @override
  String get accountName => 'Имя учетной записи';

  @override
  String get delete => 'Удалить';

  @override
  String get emptyClipboard => 'Пустой буфер обмена';

  @override
  String get decodeQrCode => 'Не удалось декодировать QR-код';

  @override
  String get proxy => 'Прокси';

  @override
  String get direct => 'Прямой';

  @override
  String get promote => 'Повышение';

  @override
  String get domainsOrIps => 'Домены/IP-адреса';

  @override
  String get addProxyDomainIp => 'Добавить прокси-домен/IP';

  @override
  String get addDirectDomainIp => 'Добавить прямой домен/IP';

  @override
  String get domain => 'Домен';

  @override
  String get type => 'Тип';

  @override
  String get invalidIp => 'Неверный IP-адрес';

  @override
  String get invalidCidr => 'Неверный CIDR';

  @override
  String get exact => 'Точный';

  @override
  String get regularExpression => 'Регулярное выражение';

  @override
  String get keyword => 'Ключевое слово';

  @override
  String get rootDomain => 'Корневой домен';

  @override
  String get addServer => 'Добавить сервер';

  @override
  String get editServer => 'Редактировать сервер';

  @override
  String get sshKey => 'SSH-ключ';

  @override
  String get selectFromFile => 'Выбрать из файла';

  @override
  String get sudoPassword => 'Пароль Sudo';

  @override
  String get statusMonitor => 'Монитор состояния';

  @override
  String get fieldRequired => 'Обязательное поле';

  @override
  String get invalidPort => 'Неверный порт';

  @override
  String get invalidAddress => 'Неверный адрес';

  @override
  String get failedToAddServer => 'Не удалось добавить сервер';

  @override
  String get memory => 'Память';

  @override
  String get storage => 'Хранилище';

  @override
  String get serverPubKey => 'Открытый ключ сервера';

  @override
  String get serverPubKeyHelper => 'Если поле не заполнено, будет принят любой открытый ключ, отправленный сервером при первом подключении, затем открытый ключ будет использоваться при последующих подключениях.';

  @override
  String get failedConnectServer => 'Не удалось подключиться';

  @override
  String get retry => 'Повторить попытку';

  @override
  String get keyPassphrase => 'Ключевая фраза-пароль';

  @override
  String get showRealtimeStatus => 'Показать статус в реальном времени';

  @override
  String get hideRealtimeStatus => 'Скрыть статус в реальном времени';

  @override
  String get app => 'Приложение';

  @override
  String get appName => 'Название приложения';

  @override
  String get prefix => 'Префикс';

  @override
  String get confirm => 'Подтверждать';

  @override
  String get addToProxy => 'Добавить в прокси?';

  @override
  String get addToDirect => 'Добавить в Direct?';

  @override
  String get addToVpnBlock => 'Обход блокировки VPN';

  @override
  String get vpnBlockDomains => 'Обход VPN-блокировки';

  @override
  String get vpnBlockDomainsDesc => 'Сайты, блокирующие VPN-трафик, будут подключаться напрямую без туннеля';

  @override
  String get addVpnBlockDomain => 'Добавить домен для обхода';

  @override
  String get vpnBlockDomainTooShort => 'Домен должен содержать не менее 5 символов';

  @override
  String get default0 => 'По умолчанию';

  @override
  String get website => 'Веб-сайт';

  @override
  String get endTime => 'Конец Времени';

  @override
  String get remainingData => 'Оставшиеся данные';

  @override
  String get update => 'Обновлять';

  @override
  String get actions => 'Действия';

  @override
  String get updateInterval => 'Интервал обновления';

  @override
  String get testArea => 'Тестовая зона';

  @override
  String get autoUpdate => 'Автоматическое обновление';

  @override
  String get unableToGetNodes => 'Не удалось получить узлы, ваш буфер обмена не содержит URL-адрес подписки, который UmiVPN может проанализировать.';

  @override
  String get unableToGetNodesEmptyClipboard => 'Не удалось получить узлы, буфер обмена пуст';

  @override
  String get subscriptionAddress => 'Адрес подписки';

  @override
  String get empty => 'Пустой';

  @override
  String get invalidHttp => 'Неверный URL-адрес HTTPS';

  @override
  String get noNode => 'Нет узла';

  @override
  String get failedToChangeOutboundMode => 'Не удалось изменить исходящий режим';

  @override
  String get failedToChangeFakeDns => 'Не удалось изменить поддельный DNS';

  @override
  String get failedToChangeBalanceMode => 'Не удалось изменить режим балансировки';

  @override
  String get failedToChangeRoutingMode => 'Не удалось изменить режим маршрутизации.';

  @override
  String get disableInAuto => 'Отключить в автоматическом режиме';

  @override
  String get area => 'Область';

  @override
  String get remark => 'Замечание';

  @override
  String get remarkAddress => 'Замечание и адрес';

  @override
  String get usable => 'Годен к использованию';

  @override
  String get speed => 'Скорость';

  @override
  String get latency => 'Задержка';

  @override
  String get selectOneOutbound => 'Выбирать';

  @override
  String get addFailedUniqueConstraint => 'Добавление не удалось, так как правило противоречит существующему правилу.';

  @override
  String get enableInAuto => 'Включить в автоматическом режиме';

  @override
  String get showClient => 'Показать клиента';

  @override
  String get connect => 'Соединять';

  @override
  String get disconnect => 'Отключить';

  @override
  String disconnectedUnexpectedly(String reason) {
    return 'Неожиданное отключение. Причина: $reason';
  }

  @override
  String get quit => 'Покидать';

  @override
  String get iosAppRoutingNoSupport => 'Маршрутизация на основе приложений в настоящее время не поддерживается на iOS.';

  @override
  String get failedToChangeInboundMode => 'Не удалось изменить входящий';

  @override
  String get inboundSystemProxyDescription => 'Обрабатывать трафик приложений, которые используют системный прокси';

  @override
  String get inboundTunDescription => 'Обрабатывать сетевой трафик всех приложений';

  @override
  String get language => 'Язык';

  @override
  String get mannual => 'Руководство';

  @override
  String get updatedAt => 'Обновлено в';

  @override
  String min(num value) {
    final intl.NumberFormat valueNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
      
    );
    final String valueString = valueNumberFormat.format(value);

    String _temp0 = intl.Intl.pluralLogic(
      value,
      locale: localeName,
      other: 'Минуты',
      one: 'Минута',
      zero: 'Минуты',
    );
    return '$valueString $_temp0';
  }

  @override
  String hour(num value) {
    final intl.NumberFormat valueNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
      
    );
    final String valueString = valueNumberFormat.format(value);

    String _temp0 = intl.Intl.pluralLogic(
      value,
      locale: localeName,
      other: 'Часы',
      one: 'Час',
      zero: 'Часы',
    );
    return '$valueString $_temp0';
  }

  @override
  String get privacyPolicy => 'политика конфиденциальности';

  @override
  String get contactUs => 'Связаться с нами';

  @override
  String get openSourceSoftwareNotice => 'Уведомление о программном обеспечении с открытым исходным кодом';

  @override
  String get copy => 'Копировать';

  @override
  String get privacyPolicySummary => 'UmiVPN собирает журналы диагностики только при включенном переключателе ниже. Эти журналы не содержат персональных данных. Нажмите кнопку ниже, чтобы ознакомиться с подробной политикой конфиденциальности.';

  @override
  String get diagnosticLogDoesNotContainPersonalData => 'Диагностические журналы не связаны с вами и не содержат персональных данных.';

  @override
  String get shareDiagnosticLogWithDeveloper => 'Делитесь журналами диагностики с разработчиками';

  @override
  String get yes => 'Да';

  @override
  String get no => 'Нет';

  @override
  String get contactUsSummary => 'Вы можете связаться с нами следующими способами. Спасибо!';

  @override
  String get contactUsFreely => 'Если у вас есть вопросы, пожалуйста, свяжитесь с нами.';

  @override
  String get bugAreWelcome => 'Сообщения об ошибках и предложения приветствуются, большое спасибо!';

  @override
  String get copiedToClipboard => 'Скопировано в буфер обмена';

  @override
  String get openSourceSoftwareNoticeText => 'В связи с использованием проектов с открытым исходным кодом по лицензии MPL-2.0 часть исходного кода данного программного обеспечения должна быть раскрыта. Для просмотра нажмите кнопку ниже.';

  @override
  String get sourceCodeUrl => 'URL к исходному коду';

  @override
  String get email => 'Электронная почта';

  @override
  String get verificationCode => 'Проверочный код';

  @override
  String get send => 'Отправлять';

  @override
  String get login => 'Авторизоваться';

  @override
  String get loginWithEmail => 'Вход по электронной почте';

  @override
  String get loginWithGoogle => 'Google';

  @override
  String get loginWithApple => 'Яблоко';

  @override
  String get loginWithMicrosoft => 'Майкрософт';

  @override
  String get newUserTrialText => 'Новые пользователи могут попробовать Pro в течение 7 дней бесплатно.';

  @override
  String get threeDayFreeTrialFirstTimeCustomers => '3-дневная бесплатная пробная версия для новых клиентов';

  @override
  String get proExpiredAt => 'Срок действия Pro';

  @override
  String get lifetimeProAccount => 'Пожизненная учетная запись Pro';

  @override
  String get addGroup => 'Добавить группу';

  @override
  String get deleteGroup => 'Удалить группу';

  @override
  String get group => 'Группа';

  @override
  String get addToGroup => 'Добавить в группу';

  @override
  String get addApp => 'Добавить приложение';

  @override
  String get noSelectedNode => 'Узел не выбран';

  @override
  String get currentlyUsingNodes => 'Используемые узлы';

  @override
  String get pleaseSelectNode => 'Пожалуйста, выберите узел';

  @override
  String get pleaseSelectSelector => 'Пожалуйста, выберите селектор';

  @override
  String get pleaseEnterRuleName => 'Пожалуйста, введите название правила';

  @override
  String get ruleName => 'Имя соответствующего правила';

  @override
  String get matchAll => 'Совпадение всех';

  @override
  String get ruleMatchCondition => 'Правило срабатывает, когда выполняются все условия. Если условий нет, правило не сработает никогда.';

  @override
  String get inboundLabel => 'Входящий';

  @override
  String get domainSet => 'Набор доменов';

  @override
  String get appSet => 'Набор приложений';

  @override
  String get ipSet => 'Набор IP-адресов';

  @override
  String get addRouterRule => 'Добавить правило маршрутизатора';

  @override
  String get addDnsRule => 'Добавить правило DNS';

  @override
  String get editRule => 'Редактировать правило';

  @override
  String get addRouter => 'Добавить режим маршрута';

  @override
  String get copyDefault => 'Копировать по умолчанию';

  @override
  String get ruleOrder => 'Правила сопоставляются сверху вниз';

  @override
  String get nodeChain => 'Цепочка узлов';

  @override
  String get nodeChainDesc => 'Выбранные узлы будут использовать следующие узлы в цепочке. Последний узел в цепочке является посадочным.';

  @override
  String get addSelector => 'Добавить селектор';

  @override
  String get selectorNameDuplicate => 'Имя селектора не может быть дублировано.';

  @override
  String get renameSelector => 'Переименовать селектор';

  @override
  String get allNodes => 'Все узлы';

  @override
  String get partialNodes => 'Частичные узлы';

  @override
  String get nodeGroup => 'Группа узлов';

  @override
  String get lowestLatency => 'Самая низкая задержка';

  @override
  String get lowLatency => 'Низкая задержка';

  @override
  String get highThroughput => 'Высокоскоростной';

  @override
  String get nameCannotBeEmpty => 'Имя не может быть пустым';

  @override
  String get setNameDuplicate => 'Имя набора не может быть дублировано.';

  @override
  String get mutuallyExclusiveSetName => 'Взаимоисключающее имя набора';

  @override
  String get include => 'Включать';

  @override
  String get exclude => 'Исключать';

  @override
  String get simple => 'Простой';

  @override
  String get advanced => 'Передовой';

  @override
  String get customDirect => 'Прямой заказ';

  @override
  String get customProxy => 'Пользовательский прокси';

  @override
  String get cnGames => 'CN Games';

  @override
  String get private => 'Частный';

  @override
  String get gfwWithoutCustomDirect => 'GFW (без прямого кастомного заказа)';

  @override
  String get gfwModeProxyDomains => 'Прокси-домены режима GFW';

  @override
  String get gfwModeProxyIps => 'IP-адреса прокси-сервера режима GFW';

  @override
  String get cnModeProxyDomains => 'Прокси-домены режима CN';

  @override
  String get cnModeDirectDomains => 'Прямые домены режима CN';

  @override
  String get cnModeDirectIps => 'Прямые IP-адреса режима CN';

  @override
  String get proxyAllModeProxyDomains => 'Прокси-домены в режиме Proxy-All';

  @override
  String get proxyAllModeDirectDomains => 'Прямые домены в режиме Proxy-All';

  @override
  String get proxyAllModeDirectIps => 'Прямые IP-адреса в режиме Proxy-All';

  @override
  String get ruBlockModeProxyDomains => 'Прокси-домены в режиме RU-Block';

  @override
  String get ruBlockModeProxyIps => 'IP-адреса прокси-серверов в режиме RU-Block';

  @override
  String get ruBlockAllModeProxyDomains => 'Прокси-домены в режиме RU-Block(All)';

  @override
  String get ruBlockAllModeProxyIps => 'IP-адреса прокси-серверов в режиме RU-Block(All)';

  @override
  String get ipToDomain => 'IP -> Домен';

  @override
  String get proFeatureDescription => 'Это функция Pro. Перейдите на Pro, чтобы получить доступ ко всем функциям.';

  @override
  String get becomePermanentPro => 'Станьте постоянным пользователем Pro';

  @override
  String get becomePermanentProDescription => 'Станьте постоянным пользователем Pro';

  @override
  String get tryPro => 'Попробуйте Pro';

  @override
  String get newUserProTrial => 'Новые пользователи могут попробовать Pro в течение 7 дней';

  @override
  String get purchase => 'Покупка';

  @override
  String get purchaseCancelled => 'Покупка отменена';

  @override
  String get verifyingPurchase => 'Подтверждение покупки...';

  @override
  String purchaseVerificationFailed(String reason) {
    return 'Не удалось подтвердить покупку: $reason';
  }

  @override
  String ifYouHavePaid(String orderId) {
    return 'Если вы оплатили заказ, не волнуйтесь: магазин автоматически вернёт вам деньги. Если у вас есть вопросы, свяжитесь с нами. Номер заказа: $orderId';
  }

  @override
  String get invalidPurchase => 'Недействительная покупка';

  @override
  String get purchaseSuccessful => 'Покупка успешна';

  @override
  String purchaseFailed(String status) {
    return 'Покупка не удалась: $status';
  }

  @override
  String get unableToConnectToStore => 'Невозможно подключиться к магазину';

  @override
  String get testflightPurchaseNotSupported => 'Версия из TestFlight не поддерживает покупки.';

  @override
  String get loginBeforePurchase => 'Пожалуйста, войдите в систему перед покупкой. Новые пользователи могут попробовать Pro-версию в течение 7 дней.';

  @override
  String get loginBeforeRestore => 'Пожалуйста, войдите в систему перед восстановлением покупки.';

  @override
  String get alternativePurchase => 'Если покупка не удалась, попробуйте другие платформы или официальный сайт.';

  @override
  String get upgradeToPermanentPro => 'Обновление до Pro';

  @override
  String get upgrade => 'Обновить';

  @override
  String get changePeriod => 'Изменить период';

  @override
  String get downgrade => 'Понизить';

  @override
  String get caseInsensitive => 'Без учета регистра';

  @override
  String get startFailed => 'Не удалось запустить';

  @override
  String startFailedWithReason(String reason) {
    return 'Не удалось запустить: $reason';
  }

  @override
  String get startFailedReasonServiceNotInstalled => 'Service is not installed. Please rerun UmiVPN as an administrator and start again, during which the service will be installed automatically, or change inbound mode.';

  @override
  String get startFailedReasonNoNode => 'Нет узла';

  @override
  String get startFailedReasonNoEnabledNode => 'Нет включенных узлов, включите хотя бы один узел';

  @override
  String get startFailedReasonNoSelected => 'Узел не выбран';

  @override
  String get noServersInDesiredCountry => 'Серверы в выбранной стране не найдены. Пожалуйста, смените страну';

  @override
  String failedToUpdateSub(String value) {
    return 'Не удалось обновить подписку: $value';
  }

  @override
  String get failedToAddSubscription => 'Не удалось добавить подписку, существует существующая подписка с такой же ссылкой.';

  @override
  String get tunNeedAdmin => 'Чтобы использовать tun, перезапустите UmiVPN от имени администратора.';

  @override
  String decodeResult(num value1, num value2) {
    final intl.NumberFormat value1NumberFormat = intl.NumberFormat.compact(
      locale: localeName,
      
    );
    final String value1String = value1NumberFormat.format(value1);
    final intl.NumberFormat value2NumberFormat = intl.NumberFormat.compact(
      locale: localeName,
      
    );
    final String value2String = value2NumberFormat.format(value2);

    String _temp0 = intl.Intl.pluralLogic(
      value1,
      locale: localeName,
      other: 'узлы',
      one: 'узел',
    );
    String _temp1 = intl.Intl.pluralLogic(
      value2,
      locale: localeName,
      other: 'узлы вышли из строя',
      one: 'узел не удался',
    );
    return 'Успешно получено $value1String $_temp0, $value2String $_temp1';
  }

  @override
  String updateSubResult(num value1, num value2, num value3, num value4) {
    final intl.NumberFormat value1NumberFormat = intl.NumberFormat.compact(
      locale: localeName,
      
    );
    final String value1String = value1NumberFormat.format(value1);
    final intl.NumberFormat value2NumberFormat = intl.NumberFormat.compact(
      locale: localeName,
      
    );
    final String value2String = value2NumberFormat.format(value2);
    final intl.NumberFormat value3NumberFormat = intl.NumberFormat.compact(
      locale: localeName,
      
    );
    final String value3String = value3NumberFormat.format(value3);
    final intl.NumberFormat value4NumberFormat = intl.NumberFormat.compact(
      locale: localeName,
      
    );
    final String value4String = value4NumberFormat.format(value4);

    String _temp0 = intl.Intl.pluralLogic(
      value1,
      locale: localeName,
      other: 'подписки',
      one: 'подписка',
    );
    String _temp1 = intl.Intl.pluralLogic(
      value2,
      locale: localeName,
      other: 'подписки',
      one: 'подписка',
    );
    String _temp2 = intl.Intl.pluralLogic(
      value3,
      locale: localeName,
      other: 'узлы',
      one: 'узел',
    );
    String _temp3 = intl.Intl.pluralLogic(
      value4,
      locale: localeName,
      other: 'узлы',
      one: 'узел',
    );
    return 'Успешно обновлено $value1String $_temp0, $value2String $_temp1 не удалось. Добавлено $value3String $_temp2, не удалось проанализировать $value4String $_temp3';
  }

  @override
  String get failedToUpdateCountry => 'Не удалось обновить области';

  @override
  String get keepAlivePeriodMustBeBetween2And60 => 'Возраст должен быть от 2 до 60 лет.';

  @override
  String get showApp => 'Показать приложение';

  @override
  String get hideApp => 'Скрыть приложение';

  @override
  String get showSystemApps => 'Показать системные приложения';

  @override
  String get hideSystemApps => 'Скрыть системные приложения';

  @override
  String get doubleTapToDelete => 'Дважды нажмите, чтобы удалить';

  @override
  String get method => 'Метод';

  @override
  String get sshKeyPath => 'Путь к файлу ключа SSH';

  @override
  String get useCommonSshKey => 'Использовать добавленный ключ SSH';

  @override
  String get addCommonSshKey => 'Добавить SSH-ключ';

  @override
  String get sshKeyContentOrPathRequired => 'Требуется как минимум одно из следующего: содержимое ключа SSH или путь к файлу ключа SSH.';

  @override
  String get failedToAddCommonSshKey => 'Не удалось добавить ключ SSH.';

  @override
  String get failedToAddCommonSshKeyDueToDuplicateName => 'Не удалось добавить ключ SSH, так как существует ключ с таким же именем.';

  @override
  String get quickDeploy => 'Быстрое развертывание';

  @override
  String get deploy => 'Развертывать';

  @override
  String get close => 'Закрывать';

  @override
  String deploySuccess(String deploy, String server) {
    return '$deploy на сервере-$server успешно выполнено';
  }

  @override
  String failedToDeploy(String value) {
    return 'Не удалось развернуть: $value';
  }

  @override
  String get peerCertChainSHA256Hash => 'SHA256';

  @override
  String get serverCA => 'Корневой центр сертификации';

  @override
  String failedToInitGrpcClient(String value) {
    return 'Не удалось инициализировать клиент grpc: $value';
  }

  @override
  String get block => 'Блокировать';

  @override
  String get failure => 'Отказ';

  @override
  String get appKeyword => 'Ключевое слово приложения';

  @override
  String get sniffDomain => 'Домен Sniff';

  @override
  String get trafficStats => 'Статистика трафика';

  @override
  String get useSshKey => 'Использовать SSH-ключ';

  @override
  String get errorOnly => 'Только ошибка';

  @override
  String get all => 'Все';

  @override
  String get failedToUndoBlockDns => 'Не удалось удалить фильтр WFP для блокировки DNS-трафика основной сетевой карты. Закройте это приложение, которое может удалить фильтр.';

  @override
  String get failedToRemoveSystemProxy => 'Не удалось удалить системный прокси-сервер. Пожалуйста, удалите его вручную в разделе «Настройки» > «Системный прокси-сервер».';

  @override
  String get installingWindowsService => 'Установка службы…';

  @override
  String get windowsServiceInstalled => 'Служба установлена!';

  @override
  String get removeWindowsService => 'Удалить службу Windows';

  @override
  String get removeWindowsServiceConfirmTitle => 'Удалить службу Windows?';

  @override
  String get removeWindowsServiceConfirmMessage => 'Будет удалена фоновая служба UmiVPN. При ошибке запустите приложение от имени администратора. В режиме TUN служба может быть установлена снова при подключении.';

  @override
  String get removeWindowsServiceConfirm => 'Удалить';

  @override
  String get removeWindowsServiceRequiresAdmin => 'Удаление службы требует запуска UmiVPN от имени администратора.';

  @override
  String get windowsServiceRemoved => 'Служба Windows удалена.';

  @override
  String failedToChangeNode(String value) {
    return 'Не удалось изменить узел: $value';
  }

  @override
  String get failureDetail => 'Подробности отказа';

  @override
  String get failedNodes => 'Неисправные узлы';

  @override
  String get failedSub => 'Неудачные подписки';

  @override
  String get addRemark => 'Добавить замечание?';

  @override
  String get multiSelect => 'Множественный выбор';

  @override
  String get share => 'Делиться';

  @override
  String get quickAction => 'Быстрое действие';

  @override
  String get deleteUnusable => 'Удалить неиспользуемые узлы';

  @override
  String get smallScreenPreference => 'Настройки малого экрана';

  @override
  String get chainProxy => 'Цепной прокси';

  @override
  String get singleNode => 'Одиночный узел';

  @override
  String get multipleNodes => 'Несколько узлов';

  @override
  String get balanceStrategy => 'Стратегия баланса';

  @override
  String get manualNodeMode => 'Ручной режим';

  @override
  String get outboundMode => 'Исходящий';

  @override
  String get random => 'Случайный';

  @override
  String get mode => 'Режим';

  @override
  String get balanceStrategyMemory => 'Память';

  @override
  String get selectingStrategy => 'Выберите стратегию';

  @override
  String get mostThroughput => 'Скорость самая высокая';

  @override
  String get allOk => 'Годен к использованию';

  @override
  String get yourDevices => 'Ваши устройства';

  @override
  String get destination => 'Место назначения';

  @override
  String get addNewNode => 'Добавить новый узел';

  @override
  String get useExistingNode => 'Использовать существующий узел';

  @override
  String get atLeastTwoNodes => 'Требуется не менее двух узлов.';

  @override
  String get advancedMode => 'Профессиональный режим';

  @override
  String get simpleMode => 'Простой режим';

  @override
  String get rule => 'Правило';

  @override
  String get set => 'Набор';

  @override
  String get selector => 'Селектор';

  @override
  String get atmoicDomainSet => 'Малый набор доменов';

  @override
  String get greatDomainSet => 'Большой набор доменов';

  @override
  String get atmoicIpSet => 'Малый набор IP-адресов';

  @override
  String get greatIpSet => 'Большой набор IP-адресов';

  @override
  String get createGreatDomainSet => 'Создайте отличный набор доменов';

  @override
  String get editGreatDomainSet => 'Редактировать большой набор доменов';

  @override
  String get createSmallDomainSet => 'Создать небольшой набор доменов';

  @override
  String get editSmallDomainSet => 'Редактировать небольшой набор доменов';

  @override
  String get editGreatIpSet => 'Редактировать отличный набор IP-адресов';

  @override
  String get createGreatIpSet => 'Создайте отличный набор IP-адресов';

  @override
  String get editAppSet => 'Редактировать набор приложений';

  @override
  String get condition => 'Состояние';

  @override
  String get range => 'Диапазон';

  @override
  String get account => 'Счет';

  @override
  String get logout => 'Выйти';

  @override
  String get geoSiteOrGeoIPFileNotFound => 'Загрузка необходимых геофайлов...';

  @override
  String get createIpSmallSet => 'Создать небольшой набор IP-адресов';

  @override
  String get editIpSmallSet => 'Редактировать IP-адрес малого набора';

  @override
  String get deleteFailed => 'Удаление не удалось';

  @override
  String get deleteAccount => 'Удалить аккаунт';

  @override
  String get deleteAccountConfirm => 'Вы уверены, что хотите удалить свою учётную запись? Это действие не может быть отменено. Если вы снова зарегистрируетесь с этим адресом, новая учётная запись не сможет использовать бесплатный тариф.';

  @override
  String get deleteAccountConfirmWord => 'удалить';

  @override
  String deleteAccountTypeConfirm(String word) {
    return 'Введите $word для подтверждения';
  }

  @override
  String get setPassword => 'Установить пароль';

  @override
  String get setPasswordDesc => 'Установите пароль, чтобы входить на других устройствах с помощью email и пароля.';

  @override
  String get newPassword => 'Новый пароль';

  @override
  String get confirmPassword => 'Подтвердите пароль';

  @override
  String get passwordTooShort => 'Пароль должен содержать не менее 6 символов';

  @override
  String get passwordsDoNotMatch => 'Пароли не совпадают';

  @override
  String get passwordUpdated => 'Пароль успешно обновлён';

  @override
  String get domainSetDescription => 'Следующий набор доменов использует прокси-DNS-сервер (по умолчанию 8.8.8.8 и 1.1.1.1) для разрешения, другие домены используют прямой DNS-сервер (по умолчанию это DNS-серверы вашей основной физической сетевой карты или 223.5.5.5 и 114.114.114.114, если первый неизвестен) для разрешения';

  @override
  String get routerRuleDescription => 'Для каждого соединения правила сопоставляются одно за другим сверху вниз. Если одно правило совпало, последующие правила не учитываются. Если ни одно правило не совпало, соединение прерывается.';

  @override
  String get dstIpSet => 'Набор IP-адресов назначения';

  @override
  String get ruleNameUmiVPNTestNodes => 'Тестирование узла UmiVPN';

  @override
  String get ruleNameInternalDnsProxyGoProxy => 'Внутренний DNS (CF)';

  @override
  String get ruleNameInternalDnsDirectGoDirect => 'Внутренний DNS (Aliyun и CF)';

  @override
  String get ruleNameProxyDnsServerGoProxy => 'Прокси-DNS-сервер по умолчанию';

  @override
  String get ruleNameDirectDnsServerGoDirect => 'Прямой DNS-сервер по умолчанию';

  @override
  String get ruleNameDnsHijack => 'Перехват DNS: непрямой домен';

  @override
  String get ruleNameCustomDirectDomain => 'Пользовательский прямой домен';

  @override
  String get ruleNameCustomDirectIp => 'Пользовательский прямой IP';

  @override
  String get ruleNameCustomProxyDomain => 'Пользовательский прокси-домен';

  @override
  String get ruleNameCustomProxyIp => 'Пользовательский прокси-IP';

  @override
  String get ruleNameProxyApp => 'Прокси-приложение';

  @override
  String get ruleNameDirectApp => 'Прямое приложение';

  @override
  String get ruleNameCnDirectIp => 'Прямые IP-адреса режима CN';

  @override
  String get ruleNameDefaultProxy => 'Прокси по умолчанию';

  @override
  String get ruleNameCnDirectDomain => 'Прямые домены режима CN';

  @override
  String get ruleNameGfwProxyDomain => 'Прокси-домены режима GFW';

  @override
  String get ruleNameGfwProxyIp => 'IP-адреса прокси-сервера режима GFW';

  @override
  String get ruleNameRuBlockProxyDomain => 'Прокси-домены в режиме RU-Block';

  @override
  String get ruleNameRuBlockProxyIp => 'IP-адреса прокси-серверов в режиме RU-Block';

  @override
  String get ruleNameRuBlockAllProxyDomain => 'Прокси-домены в режиме RU-Block(All)';

  @override
  String get ruleNameRuBlockAllProxyIp => 'IP-адреса прокси-серверов в режиме RU-Block(All)';

  @override
  String get ruleNameDefaultDirect => 'По умолчанию Прямой';

  @override
  String get ruleNameGlobalDirectDomain => 'Прямые домены в режиме Proxy-All';

  @override
  String get ruleNameGlobalDirectIp => 'Прямые IP-адреса в режиме Proxy-All';

  @override
  String get addAppSet => 'Добавить набор приложений';

  @override
  String get pro => 'Пожизненная учетная запись Pro';

  @override
  String get proxyShare => 'Поделиться прокси';

  @override
  String get sniff => 'Нюхать';

  @override
  String get proxyShareDesc => 'Включите входящие HTTP и SOCKS после запуска VPN, чтобы другие устройства в локальной сети могли подключаться к интернету через этот компьютер. Имя входящего трафика — «proxyShare», его можно использовать в правилах.';

  @override
  String get loginSuccess => 'Успешный вход';

  @override
  String get emailLogin => 'Войти по электронной почте';

  @override
  String get google => 'Google';

  @override
  String get apple => 'Яблоко';

  @override
  String get microsoft => 'Майкрософт';

  @override
  String get rateApp => 'Оценить UmiVPN';

  @override
  String get rateAppPromptDesc => 'Нравится UmiVPN? Короткий отзыв в Microsoft Store поможет другим найти нас. Спасибо!';

  @override
  String get notNow => 'Не сейчас';

  @override
  String get userConsend => 'После входа в систему ваш адрес электронной почты будет храниться на нашем сервере до тех пор, пока вы не удалите свою учётную запись. Это необходимо для обеспечения возможности входа в учётную запись. Мы не передаем ваш адрес электронной почты третьим лицам. Разрешаете ли вы нам хранить ваш адрес электронной почты?';

  @override
  String get okay => 'Хорошо';

  @override
  String get disagree => 'Не согласен';

  @override
  String get reject => 'Отклонять';

  @override
  String get greatSetDescription1 => 'Большой набор состоит из небольших наборов или других больших наборов. При определении принадлежности домена/IP-адреса к набору в первую очередь рассматриваются исключенные наборы. Если домен входит в какой-либо из исключенных наборов, то он отсутствует в наборе. ';

  @override
  String get greatSetDescription2 => 'В большом наборе может быть взаимоисключающий набор. Если домен/IP-адрес входит в набор A, то этот домен/IP-адрес не входит в свой взаимоисключающий набор.';

  @override
  String get pleaseLoginFirst => 'Пожалуйста, сначала войдите в систему';

  @override
  String get telegram => 'Телеграмма';

  @override
  String failedToDownloadGeoData(String value) {
    return 'Не удалось загрузить GeoData: $value';
  }

  @override
  String get doNotUse1080IOS => 'Не используйте 1080 на iOS';

  @override
  String get deletedNode => 'Удаленный узел';

  @override
  String selectorContainsDeletedLandHandler(String value) {
    return 'Селектор $value использует удаленный узел в качестве целевого узла, пожалуйста, удалите его и повторите попытку.';
  }

  @override
  String get tunIpv6Settings => 'Настройки IP TUN';

  @override
  String get alwaysEnableIpv6 => 'Всегда включать IPv6';

  @override
  String get dependsOnDefaultNic => 'Зависит от физической сетевой карты по умолчанию';

  @override
  String get dependsOnDefaultNicDesc => 'Если физическая сетевая карта по умолчанию поддерживает IPv6, то сетевая карта TUN также будет поддерживать IPv6, в противном случае IPv6 не поддерживается.';

  @override
  String get tunRejectIpv6 => 'Быстрый откат с IPv6';

  @override
  String get tunRejectIpv6Desc => 'Если выбранный узел не поддерживает IPv6, IPv6-соединения сразу отклоняются, чтобы приложения быстро переключались на IPv4';

  @override
  String get ipv6UseDomain => 'Подключение к IPv6 по домену';

  @override
  String get ipv6UseDomainDesc => 'Если выбранный узел не поддерживает IPv6, подключение к IPv6-адресам выполняется по определённому доменному имени вместо IPv6-адреса';

  @override
  String get emptyAaaaWithoutIpv6 => 'Пустые ответы DNS для IPv6';

  @override
  String get emptyAaaaWithoutIpv6Desc => 'Если узел или прямое подключение, которое будет использовано для домена, не поддерживает IPv6, на IPv6-запросы DNS (AAAA) возвращается пустой ответ, чтобы приложения сразу использовали IPv4';

  @override
  String failedToCreateAllFirstLaunch(String value) {
    return 'Не удалось создать таблицы базы данных: $value';
  }

  @override
  String failedToInsertDefaultData(String value) {
    return 'Не удалось вставить данные по умолчанию в базу данных: $value';
  }

  @override
  String newVersionDownloadedDialog(String version) {
    return 'Новая версия $version загружена, установить ее?';
  }

  @override
  String get skipThisVersion => 'Пропустить эту версию';

  @override
  String get install => 'Установить';

  @override
  String get later => 'Напомнить мне позже';

  @override
  String get autoUpdateDescription => 'Автоматически загружает новую версию и уведомляет вас, когда она будет готова';

  @override
  String downloading(String version) {
    return 'Загрузка $version...';
  }

  @override
  String installFailed(String reason) {
    return 'Не удалось установить обновление, причина: $reason';
  }

  @override
  String get tun46SettingIpv4Only => 'Только IPv4';

  @override
  String get tun46SettingIpv4AndIpv6 => 'IPv4 и IPv6';

  @override
  String get ad => 'Реклама';

  @override
  String get advancedSettingDesc => 'Настройки, связанные с VPN';

  @override
  String get fakeDnsDesc => 'FakeDNS can reduce latency';

  @override
  String get fakeDnsAllDomains => 'FakeDNS для всех доменов';

  @override
  String get fakeDnsAllDomainsDesc => 'Использовать FakeDNS для всех доменов, а не только для проксируемых. VPN будет переподключён';

  @override
  String get hijackAllDns => 'Перехватывать все DNS-запросы';

  @override
  String get hijackAllDnsDesc => 'Обрабатывать все DNS-запросы, а не только отправленные на DNS-серверы сетевого интерфейса по умолчанию. VPN будет переподключён';

  @override
  String get failedToChangeDnsHijack => 'Не удалось изменить настройку перехвата DNS';

  @override
  String get directFallback => 'Резервное прямое подключение';

  @override
  String get directFallbackDesc => 'Если прямое подключение к IP не установлено за 3 секунды, также подключаться к его домену и использовать соединение, установленное первым. VPN будет переподключён';

  @override
  String get failedToChangeDirectFallback => 'Не удалось изменить настройку резервного прямого подключения';

  @override
  String get proxyPorts => 'Порты локального прокси';

  @override
  String get proxyPortRandom => 'Случайные';

  @override
  String get proxyPortFixed => 'Фиксированные';

  @override
  String get proxyPortRandomDesc => 'Порты локальных HTTP- и SOCKS-прокси в режиме системного прокси. Используются 10800 (HTTP) и 10801 (SOCKS); если порт занят, будет использован случайный свободный порт';

  @override
  String get proxyPortFixedDesc => 'Порты локальных HTTP- и SOCKS-прокси в режиме системного прокси. Всегда используются указанные выше порты; если порт занят, VPN может не подключиться. VPN будет переподключён';

  @override
  String get proxyPortsMustDiffer => 'Порты HTTP и SOCKS должны различаться';

  @override
  String get reset => 'Сбросить';

  @override
  String get balanceMode => 'Режим балансировки';

  @override
  String get balanceModeDesc => 'Использовать несколько серверов одновременно';

  @override
  String get general => 'Общий';

  @override
  String get light => 'Свет';

  @override
  String get dark => 'Темный';

  @override
  String get system => 'Система';

  @override
  String get themeMode => 'Тема';

  @override
  String get serverError => 'Ошибка сервера';

  @override
  String get gfwDesc => 'Все домены/IP-адреса, заблокированные GFW, подключаются через прокси, остальные — напрямую.';

  @override
  String get cnDesc => 'Все домены/IP-адреса материкового Китая переходят на прямой доступ, остальные — на прокси-сервер.';

  @override
  String get proxyAllDesc => 'Все нечастные домены/IP-адреса переходят на прокси-сервер';

  @override
  String get whitelist => 'Whitelist';

  @override
  String get whitelistDesc => 'Только выбранные приложения проходят через UmiVPN; остальные обходят VPN';

  @override
  String get whitelistAppsHint => 'Выберите приложения, которые должны проходить через UmiVPN';

  @override
  String get whitelistEmptyMessage => 'Пожалуйста, выберите приложения, которые должны проходить через UmiVPN';

  @override
  String get whitelistRequiresTun => 'Режим Whitelist требует TUN';

  @override
  String get dnsRule => 'Правила DNS';

  @override
  String get dnsRuleNameGfwProxyFake => 'Прокси-домены режима GFW (A/AAAA)';

  @override
  String get dnsRuleNameGfwProxy => 'Прокси-домены режима GFW';

  @override
  String get dnsRuleNameRuBlockProxyFake => 'Прокси-домены в режиме RU-Block (A/AAAA)';

  @override
  String get dnsRuleNameRuBlockProxy => 'Прокси-домены в режиме RU-Block';

  @override
  String get dnsRuleNameRuBlockAllProxyFake => 'Прокси-домены режима RU-Block(All) (A/AAAA)';

  @override
  String get dnsRuleNameRuBlockAllProxy => 'Прокси-домены в режиме RU-Block(All)';

  @override
  String get dnsRuleNameCnProxyFake => 'Прокси-домены режима CN (A/AAAA)';

  @override
  String get dnsRuleNameCnProxy => 'Прокси-домены режима CN';

  @override
  String get dnsRuleNameProxyAllProxyFake => 'Прокси-домены в режиме Proxy-All (A/AAAA)';

  @override
  String get dnsRuleNameProxyAllProxy => 'Прокси-домены в режиме Proxy-All';

  @override
  String get dnsRuleNameDefaultDirect => 'Другие';

  @override
  String get routerRules => 'Правила маршрутизатора';

  @override
  String get dnsRuleDesc => 'Для каждого DNS-запроса правила сопоставляются по одному, начиная с самого верха. Если правило совпало, следующее правило не учитывается. DNS-сервер, указанный в правиле, будет использоваться для обработки DNS-запроса.';

  @override
  String get dnsServer => 'DNS-сервер';

  @override
  String get howDnsRuleMatch => 'Если все условия совпадают или ни одно условие не включено, правило DNS срабатывает.';

  @override
  String get selectAtleastOneDnsServer => 'Выберите хотя бы один DNS-сервер';

  @override
  String get dnsType => 'Тип DNS';

  @override
  String get directDnsServer => 'Прямой DNS-сервер';

  @override
  String get proxyDnsServer => 'Прокси DNS-сервер';

  @override
  String get addDnsServer => 'Добавить DNS-сервер';

  @override
  String get useDefaultDnsServer => 'Используйте DNS-серверы сетевой карты по умолчанию. Если не удаётся получить доступ к серверам, используйте указанные выше серверы.';

  @override
  String get useDefaultNicDnsServer => 'Используйте DNS-серверы сетевой карты по умолчанию. Если не удаётся получить доступ к серверам, используйте следующее:';

  @override
  String get addDnsAddressHint => 'Поддерживается несколько адресов. Разделяйте их запятыми. Каждый DNS-запрос будет отправлен на все адреса одновременно, будет использован первый ответ.';

  @override
  String get invalidUrl => 'Неверный URL-адрес';

  @override
  String get duplicateDnsServerName => 'Дублирующееся имя DNS-сервера';

  @override
  String get dnsTypeConditionDesc => 'Если флажок установлен, это условие включено. Условие выполняется только в том случае, если тип DNS-запроса соответствует выбранному типу.';

  @override
  String enabledConditions(num number) {
    final intl.NumberFormat numberNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
      
    );
    final String numberString = numberNumberFormat.format(number);

    return 'Включенные условия: $numberString';
  }

  @override
  String get showSelector => 'Показать селектор';

  @override
  String get hideSelector => 'Скрыть селектор';

  @override
  String get showHandler => 'Показать обработчик';

  @override
  String get hideHandler => 'Скрыть селектор';

  @override
  String get restoreIAP => 'Восстановить покупку';

  @override
  String get debugLog => 'Журнал отладки';

  @override
  String get upload => 'Загрузить';

  @override
  String get saveToDownloadFolder => 'Сохранить для загрузки';

  @override
  String get saveToDownloadFolderDesc => 'Переместите журналы в папку «Загрузки».';

  @override
  String get debugLogDesc => 'Если у вас возникли проблемы при использовании UmiVPN, вы можете включить кнопку и дождаться повторного возникновения проблемы, затем нажать кнопку «Загрузить», чтобы загрузить логи. Не забудьте закрыть её и удалить логи после загрузки. Журналы разработчика не загружаются автоматически, поскольку содержат информацию о вашей сетевой активности, включая используемые вами веб-сайты и приложения. Мы удаляем логи сразу после их обработки.';

  @override
  String get clashFormatSupported => 'Поддерживаются только файлы правил коллизий.';

  @override
  String get network => 'Сеть';

  @override
  String get source => 'Источник';

  @override
  String get fallbackToProxy => 'Возврат к прокси-серверу';

  @override
  String get fallbackToProxySetting => 'При сбое прямого соединения используется резервный прокси-сервер. Будет использован узел, выбранный селектором «Прокси». Если селектор не существует, будет выбран случайный узел.';

  @override
  String get installAsWinService => 'Добавить UmiVPN в службу Windows';

  @override
  String get installAsWinServiceDesc => 'Перед использованием TUN необходимо добавить UmiVPN в службу Windows. Нажмите «Да», чтобы установить UmiVPN как службу. Для этого потребуется дать разрешение в следующем окне запроса UAC.';

  @override
  String get placeOnTop => 'Вершина';

  @override
  String get stopPlaceOnTop => 'Untop';

  @override
  String fallbackTo(String node) {
    return 'Возврат к $node';
  }

  @override
  String get pingTestMethod => 'Метод проверки задержки';

  @override
  String get pingReal => 'Реальная задержка';

  @override
  String get pingRealDesc => 'Время, затраченное на получение результата';

  @override
  String get pingRtt => 'RTT';

  @override
  String get pingRttDesc => 'Время прохождения сигнала до сервера и обратно';

  @override
  String get startOnBoot => 'Запуск при загрузке';

  @override
  String get startOnBootDesc => 'Запускать UmiVPN автоматически при запуске';

  @override
  String get alwaysOn => 'Всегда включен';

  @override
  String get alwaysOnDesc => 'Пока вы не нажали кнопку «Отключить», всегда старайтесь оставаться подключенным, когда приложение запущено.';

  @override
  String get checkAndUpdate => 'Проверить и обновить';

  @override
  String get noNewVersion => 'Нет новых версий';

  @override
  String get enableSystemExtension => 'Включите UmiVPN SystemExtension, перейдя в Системные настройки -> Общие -> Элементы входа и расширения -> Сетевые расширения.';

  @override
  String get systemProxyPortSetting => 'Настройка порта системного прокси-сервера';

  @override
  String get randomPorts => 'Случайные порты';

  @override
  String get staticPorts => 'Статические порты';

  @override
  String get whenNoDomain => 'Снифф, когда нет информации о домене';

  @override
  String get enable => 'Давать возможность';

  @override
  String get disable => 'Запрещать';

  @override
  String get checkUpdate => 'Проверить обновление';

  @override
  String get handlerCopiedSuccess => 'Копирование выполнено успешно. Узел добавлен в группу по умолчанию.';

  @override
  String get hysteriaRejectQuic => 'Истерия отвергает QUIC';

  @override
  String get syncBackup => 'Синхронизация и резервное копирование';

  @override
  String get cloudSync => 'Облачная синхронизация';

  @override
  String get cloudSyncDesc1 => 'Синхронизируйте базу данных между несколькими устройствами. ';

  @override
  String get cloudSyncDesc2 => 'Для устройств Android с установленными сервисами Google и устройств Apple, которые могут взаимодействовать с серверами Google FCM, синхронизация выполняется в режиме реального времени. В противном случае синхронизация будет происходить каждые 5 минут.';

  @override
  String get cloudSyncDesc3 => 'Данные синхронизации будут автоматически удалены из облака после того, как ваше устройство их скачает. Если ваше устройство не скачает их в течение 7 дней, данные будут удалены из облака.';

  @override
  String get nodeSub => 'Узел/Подписка';

  @override
  String get routeSetDNSSelector => 'Правило/Набор/Селектор/DNS';

  @override
  String get selectorSetting => 'Настройки селектора';

  @override
  String get serverKey => 'Сервер/Ключ';

  @override
  String get lanSync => 'Синхронизация по локальной сети';

  @override
  String get sync => 'Синхронизация';

  @override
  String get conditaionWarn1 => 'В большинстве случаев условия домена и условия IP-адреса не должны существовать одновременно. Если они присутствуют одновременно, правило сработает только в том случае, если запрос содержит информацию как о домене, так и об IP-адресе, что случается не всегда.';

  @override
  String get setName => 'Установить имя';

  @override
  String get addSet => 'Добавить набор';

  @override
  String get domainIpAppConditionDesc => 'Если домен/IP-адрес/приложение запроса входит в любой из наборов, правило срабатывает.';

  @override
  String get backup => 'Резервное копирование базы данных';

  @override
  String get autoBackup => 'Автоматическое резервное копирование';

  @override
  String get autoBackupDesc => 'Автоматически выполнять резервное копирование базы данных в облако один раз в день.';

  @override
  String get currentBackup => 'Текущая резервная копия';

  @override
  String get uploadDb => 'Загрузить';

  @override
  String get restoreDb => 'Восстановить';

  @override
  String get deleteCloudDb => 'Удалить базу данных в облаке';

  @override
  String get uploadDbSuccess => 'База данных успешно загружена';

  @override
  String get restoreDbSuccess => 'Восстановление базы данных успешно завершено';

  @override
  String get deleteDbSuccess => 'Удалить успешно';

  @override
  String get gridView => 'Вид сетки';

  @override
  String get listView => 'Вид списка';

  @override
  String get sort => 'Сортировать';

  @override
  String get clear => 'Прозрачный';

  @override
  String get fallbackRetryDomain => 'Повторить домен';

  @override
  String get fallbackRetryDomainDesc => 'Если прокси-подключение использует IP-адреса и не удалось подключиться из-за тайм-аута ввода-вывода (например, из-за загрязнения DNS), используйте домен в качестве целевого и повторите попытку. Сначала будет использован домен, полученный с помощью сниффинга, а если он недоступен, будет использован домен IP-to-domain.';

  @override
  String get backupPasswordDesc => 'Используется для шифрования базы данных. Восстановление резервных копий возможно только с устройств с этим паролем. Пароль зашифрован и хранится локально.';

  @override
  String get syncPasswordDesc => 'Используется для шифрования данных синхронизации. Только устройства с этим паролем могут успешно синхронизировать данные. Пароль шифруется и хранится локально.';

  @override
  String get addDomainIpAppSet => 'Добавить набор доменов/приложений/IP-адресов';

  @override
  String get unsaved => 'Несохраненный';

  @override
  String get rememberPasswordInMemory => 'Запомните пароль sudo для дальнейшего использования.';

  @override
  String get doNotShowAgain => 'Не показывать снова';

  @override
  String get rpmTunNotice => 'При включении TUN режим переадресации по обратному пути устанавливается на значение Loose(2) и возвращается к состоянию, которое было при отключении. Подробнее о переадресации по обратному пути можно узнать на следующем веб-сайте.';

  @override
  String get internalDnsDesc => 'Внутренние DNS-серверы используются для разрешения доменов при исходящих звонках. Их два: один — internal-dns-proxy, который использует селектор прокси для подключения к 1.1.1.1; другой — internal-dns-direct, который использует прямое подключение к 223.5.5.5 и 1.1.1.1. Первым используется internal-dns-direct, а в случае неудачи — internal-dns-proxy.';

  @override
  String get nodeSetDesc => 'Существует небольшой набор доменов под названием «__node__», содержащий домены и SNI всех узлов. Также существует небольшой набор IP-адресов под названием «__node__», содержащий IP-адреса всех узлов.';

  @override
  String get dnsNameDesc => 'Имя DNS-сервера можно указать во входящем условии, чтобы указать, какой узел он использует.';

  @override
  String get directAppSetDesc => 'На Android приложения из набора прямых приложений не будут проходить через UmiVPN (разделенный туннель)';

  @override
  String get deleteDebugLogs => 'Удалить журналы отладки';

  @override
  String get conditionDesc => 'Если у соединения нет информации об IP-адресе, условие IP-адреса будет ложным, и правило не сработает. Аналогично, если у соединения нет информации о домене, условие домена будет ложным, и правило не сработает.';

  @override
  String get lookupEch => 'Поиск ECH';

  @override
  String get lookupEchDesc => 'Если включено и указанная выше конфигурация ECH пуста, конфигурация ECH будет найдена на DNS-сервере. Если поиск успешен, использовать ECH, в противном случае не использовать ECH.';

  @override
  String get adWanted => 'Опубликовать рекламу';

  @override
  String get basicQuickDeployTitle => 'Два ядра, четыре протокола';

  @override
  String get basicQuickDeploySummary => 'Развертывание ядер Xray, Hysteria и настройка узлов с четырьмя распространенными протоколами';

  @override
  String get basicQuickDeployDetails => 'Установите Xray-core и Hysteria, а также разверните следующие четыре входящих сервера. Если на сервере уже установлены Xray или Hysteria, исходная конфигурация будет заменена. Если на сервере не включена поддержка BBR, BBR будет включен.';

  @override
  String get basicQuickDeployContent1 => 'Vmess пять случайных портов';

  @override
  String get basicQuickDeployContent2 => 'Shadowsocks пять случайных портов';

  @override
  String get basicQuickDeployContent3 => 'Порт Hysteria 443';

  @override
  String get basicQuickDeployContent4 => 'Порт Vless-XTLS-Vision 443';

  @override
  String get masqueradeQuickDeployTitle => 'Реальность/XHTTP';

  @override
  String get masqueradeQuickDeploySummary => 'Установите Xray-core и разверните входящий трафик Reality/XHTTP. Если на сервере уже установлен Xray, исходная конфигурация будет заменена. Если на сервере не включена поддержка BBR, BBR будет включен.';

  @override
  String get masqueradeQuickDeployDetails => 'Установите Xray-core и разверните входящий трафик Reality/XHTTP. Если на сервере уже установлен Xray, исходная конфигурация будет заменена. Если на сервере не включена поддержка BBR, BBR будет включен.';

  @override
  String fatalError(String error) {
    return 'Произошла ошибка. Перезапустите UmiVPN. Ошибка: $error';
  }

  @override
  String get exit => 'Выход';

  @override
  String get info => 'Информация';

  @override
  String get selectAtleastOneSelector => 'Выберите хотя бы один селектор';

  @override
  String get addRouteMode => 'Добавить режим маршрута';

  @override
  String get setNameProxyApp => 'Прокси';

  @override
  String get setNameDirectApp => 'Прямой';

  @override
  String get defaultSelectorTag => 'Прокси';

  @override
  String get selectAtleastOneNode => 'Выберите хотя бы один узел';

  @override
  String insertDefaultError(String error) {
    return 'Не удалось вставить данные по умолчанию. Перезапустите UmiVPN и добавьте их на страницу маршрутизации. Причина: $error';
  }

  @override
  String get pleaseSelectARoutingMode => 'Пожалуйста, выберите режим маршрутизации';

  @override
  String get addRouteModeNotice => 'Нажмите кнопку +, чтобы добавить режим маршрутизации.';

  @override
  String get freeUserCannotUseCustomRoutingMode => 'Пользователи бесплатной версии не могут использовать пользовательские режимы маршрутизации. Выберите режим маршрутизации по умолчанию. Вы можете добавить режимы маршрутизации по умолчанию на странице маршрутизации.';

  @override
  String get defaultRouteModes => 'Режимы по умолчанию';

  @override
  String get custom => 'Обычай';

  @override
  String get geositeUrlDesc => 'Если пусто, будет использоваться geosite.dat, предоставленный LoyalSoldier.';

  @override
  String get geoUrlDesc => 'Если пусто, будет использоваться geoip.dat, предоставленный LoyalSoldier.';

  @override
  String get ruBlocked => 'Россия заблокирована';

  @override
  String get ruBlockedDesc => 'Заблокированные в России домены/IP-адреса переходят на прокси, остальные — на прямую.';

  @override
  String get ruBlockedAll => 'Россия заблокирована (все)';

  @override
  String get ruBlockedAllDesc => 'Все домены/IP-адреса, заблокированные в России, переходят на прокси, остальные — на прямую.';

  @override
  String get dnsServerProxy => 'Прокси DNS-сервер';

  @override
  String get dnsServerDirect => 'Прямой DNS-сервер';

  @override
  String get sniffDomainForIpConnection => 'Если соединение использует целевой IP-адрес, прослушивайте домен';

  @override
  String get resolveDomain => 'Для подключений с использованием доменных адресов используйте DNS для разрешения IP-адресов. Когда каждый разрешенный IP-адрес делает условие IP-адреса истинным, условие становится истинным.';

  @override
  String get skipSniff => 'Нет нюха';

  @override
  String get resolve => 'Ресовле';

  @override
  String get skipResolve => 'Нет решимости';

  @override
  String get describeTheProblem => 'Опишите проблему, с которой вы столкнулись. Если вы уже обращались в службу поддержки клиентов, оставьте поле пустым.';

  @override
  String get debugLogNotAvailable => 'Функция журнала разработчика недоступна в версии, отличной от магазина.';

  @override
  String get useBloomFilter => 'Используйте фильтр Блума в iOS';

  @override
  String get useBloomFilterDesc => 'Фильтр Блума может сократить использование памяти, однако существует небольшая вероятность (1%) ложных срабатываний: домены, не входящие в набор, могут быть ошибочно классифицированы как входящие в набор.';

  @override
  String get addFromClashRuleFiles => 'Добавить из файлов правил коллизий';

  @override
  String get selectFromInstalledApps => 'Выбрать из установленных приложений';

  @override
  String get ipToDomainDesc => 'Связь IP -> Домен берётся из недавней истории DNS. Поскольку многие домены могут быть преобразованы в один и тот же IP-адрес, это может быть не настоящий домен. Поэтому соединение, скорее всего, будет содержать домен, но это не гарантируется.';

  @override
  String get followingAiTranslated => 'Перевод на следующие языки осуществляется с помощью искусственного интеллекта, поэтому он может быть неточным.';

  @override
  String get addToDefault => 'Добавить в группу по умолчанию';

  @override
  String get managePlan => 'Manage Plan';

  @override
  String get managePlanDesc => 'Upgrade, downgrade or cancel subscription';

  @override
  String get availablePlans => 'Available Plans';

  @override
  String get currentPlan => 'Current Plan';

  @override
  String get dontCancelSubscription => 'Don\'t Cancel Subscription';

  @override
  String get cancelSubscription => 'Cancel Subscription';

  @override
  String get manageSubscription => 'Manage Subscription';

  @override
  String get noTokenFound => 'No token found';

  @override
  String get subscriptionReactivated => 'Subscription reactivated';

  @override
  String get subscriptionCancelled => 'Subscription cancelled';

  @override
  String get couldNotOpenCustomerPortal => 'Could not open customer portal';

  @override
  String get noPortalUrlReceived => 'No portal URL received';

  @override
  String failedToOpenCustomerPortal(String errorMessage) {
    return 'Failed to open customer portal: $errorMessage';
  }

  @override
  String get couldNotOpenPlayStoreSubscriptions => 'Could not open Play Store subscriptions';

  @override
  String get couldNotOpenAppStoreSubscriptions => 'Не удалось открыть управление подпиской. Перейдите в Настройки > [Ваше имя] > Подписки, чтобы управлять подпиской.';

  @override
  String get cannotDeleteAccountWithActiveSubscription => 'You cannot delete your account while you have an active subscription. Please cancel your subscription first.';

  @override
  String get visitOfficialWebsite => 'Visit Official Website';

  @override
  String get noPlansAvailable => 'No plans available';

  @override
  String get noPricingOptionsAvailable => 'No pricing options available for this plan';

  @override
  String get priceIdNotAvailable => 'Price ID not available for this plan';

  @override
  String get noAuthenticationTokenFound => 'No authentication token found';

  @override
  String get couldNotOpenCheckoutUrl => 'Could not open checkout URL';

  @override
  String get noCheckoutUrlReceived => 'No checkout URL received';

  @override
  String failedToCreateCheckoutSession(String errorMessage) {
    return 'Failed to create checkout session: $errorMessage';
  }

  @override
  String get monthlyTraffic => 'Monthly Traffic';

  @override
  String get unlimitedData => 'Unlimited Data';

  @override
  String get currentLocation => 'Location';

  @override
  String get currentLocationUnavailable => 'Текущее местоположение недоступно. Выберите другое.';

  @override
  String get jumpToSelected => 'К выбранному';

  @override
  String get selectLocation => 'Выберите локацию';

  @override
  String get showRealtimeLogs => 'Показать журналы в реальном времени';

  @override
  String get byArea => 'По региону';

  @override
  String get byServer => 'По серверу';

  @override
  String get byHandler => 'По обработчику';

  @override
  String handlerCount(int count) {
    return '$count обработчиков';
  }

  @override
  String get noHandlersMessage => 'К сожалению, подходящий обработчик сейчас недоступен. Измените локацию или попробуйте позже.';

  @override
  String get expired => 'Expired';

  @override
  String get today => 'Today';

  @override
  String get tomorrow => 'Tomorrow';

  @override
  String days(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
      
    );
    final String countString = countNumberFormat.format(count);

    return '$countString дней';
  }

  @override
  String get areYouSureReactivate => 'Are you sure you want to reactivate?';

  @override
  String get areYouSureCancel => 'Вы уверены, что хотите отменить?';

  @override
  String get subscriptionCancelDialogBody => 'После отмены вы продолжите иметь доступ до конца текущего периода оплаты.';

  @override
  String get subscriptionCancelDialogStripeReactivationInfo => 'Вы можете повторно активировать подписку в любое время.';

  @override
  String get failedToReactivateSubscription => 'Не удалось повторно активировать подписку';

  @override
  String get failedToCancelSubscription => 'Не удалось отменить подписку';

  @override
  String get cancelled => 'Cancelled';

  @override
  String get dataRefresh => 'Обновление данных';

  @override
  String get renewalDate => 'Renewal';

  @override
  String get endDate => 'End';

  @override
  String get subscribe => 'Subscribe';

  @override
  String get current => 'Current';

  @override
  String get selectBillingPeriod => 'Select Billing Period';

  @override
  String get subscriptionBillingNotice => 'Карты UnionPay (China Union) могут быть отклонены. Это подписка — оплата списывается в каждом расчетном периоде. Отменить можно в любое время.';

  @override
  String get activeSubscriptionFound => 'Active Subscription Found';

  @override
  String get activeSubscriptionFoundMessage => 'You already have an active subscription from other source. Please cancel that subscription before subscribing to this plan. If you cancel that subscription and subscribe to this plan, benefits of the old subscription will be lost.';

  @override
  String get warningExistingSubscription => 'Warning: Existing Subscription';

  @override
  String get warningExistingSubscriptionMessage => 'You currently have a canceled subscription that has not ended yet. Subscribing to a new plan now will cause you to lose the benefits of your existing subscription, even though it has not ended.';

  @override
  String get loginRequired => 'Login Required';

  @override
  String get loginRequiredMessage => 'Please log in before purchasing a subscription.';

  @override
  String get failedToLoadPlans => 'Failed to load plans';

  @override
  String get failedToLoadPlansMessage => 'Please visit our website to view available plans.';

  @override
  String get copyDatabase => 'Copy Database';

  @override
  String get fromClipboard => 'From Clipboard';

  @override
  String get selectQrCode => 'Select QR Code';

  @override
  String get youtube => 'Youtube';

  @override
  String get perMonth => 'per month';

  @override
  String get perQuarter => 'per quarter';

  @override
  String get perHalfYear => 'per half year';

  @override
  String get perYear => 'per year';

  @override
  String willRenewTo(String plan, String period) {
    return 'Будет продлено до $plan ($period)';
  }

  @override
  String get securelyConnected => 'SECURELY CONNECTED';

  @override
  String get versionTooOld => 'Version Too Old';

  @override
  String get versionTooOldMessage => 'Your app version is too old. Please upgrade to the latest version to continue.';

  @override
  String get noServers => 'No Servers';

  @override
  String get noServersMessage => 'Sorry, no server matching your choice is available now. Please change location or try again later.';

  @override
  String get selectRouteMode => 'Select Route Mode';

  @override
  String get welcomeToUmiVPN => 'Добро пожаловать в UmiVPN!';

  @override
  String get gotIt => 'Понятно';

  @override
  String get enableAppOpenAds => 'Включить рекламу при открытии приложения';

  @override
  String get enableAppOpenAdsDesc => 'Включите рекламу при открытии приложения, чтобы получить 20 минут времени подключения вместо 15 минут. Реклама будет появляться при открытии приложения.';

  @override
  String get showHomeAds => 'Реклама на главной';

  @override
  String get showHomeAdsDesc => 'Показывать рекламу на главной странице. Отключите, если не хотите её видеть.';

  @override
  String get noTorrect => 'No Torrenting';

  @override
  String get noTorrectDesc => 'UmiVPN cannot be used for torrenting, torrenting traffic will not go through VPN tunnels. They will be go directly to the public Internet';

  @override
  String get privacy0 => 'Email Address';

  @override
  String get privacy0Desc => 'For account creation and authentication';

  @override
  String get privacy1 => 'Google Account Display Name (if using Google login)';

  @override
  String get privacy1Desc => 'For providing Google login service';

  @override
  String get privacy3 => 'Data Usage';

  @override
  String get privacy3Desc => 'For providing traffic statistics, pricing, and preventing abuse';

  @override
  String get privacy4 => 'Logged-in Device Count';

  @override
  String get privacy4Desc => 'To prevent account sharing and abuse';

  @override
  String get privacy5 => 'VPN Connection Duration';

  @override
  String get privacy5Desc => 'To prevent abuse and violation of Terms of Service';

  @override
  String get privacy6 => 'Device Model';

  @override
  String get privacy6Desc => 'To prevent account sharing';

  @override
  String get privacyAssurance0 => 'We do not collect other personal data, such as browsing history, IP address.';

  @override
  String get privacyAssurance1 => 'We do not sell, trade, or rent your personal data to third parties.';

  @override
  String get personalDataWeCollect => 'The personal data we collect:';

  @override
  String get vpnServiceDesc => 'UmiVPN uses VPNService to make your internet experience more secure, private, and stable. During the use of VPNService, we will provide you with the best server based on your IP address, and we will not share or store your IP address.';

  @override
  String get directAppTipTitle => 'Набор приложений Direct';

  @override
  String get directAppTipDesc => 'Для лучшей производительности и экономии заряда рекомендуем добавлять приложения, которым не нужен VPN, в набор Direct.';

  @override
  String get viewDirectAppTutorial => 'Открыть инструкцию';

  @override
  String get tutorial => 'Инструкция';

  @override
  String get autoCheck => 'Automatically Check New Version';

  @override
  String get autoCheckDesc => 'Automatically check for newer versions and remind you when there is one';

  @override
  String failedToFetchProfile(String error) {
    return 'Failed to fetch profile $error';
  }

  @override
  String get noDataRemaining => 'No monthly data remaining';

  @override
  String get saved => 'Saved';

  @override
  String get androidDirectAppDescription => 'On Android, apps with Exact type will not be handled by UmiVPN, they will go directly to the internet';

  @override
  String get oneTimePurchase => 'One Time Purchase';

  @override
  String get oneMonth => 'One Month';

  @override
  String get oneQuarter => 'One Quarter';

  @override
  String get oneHalfYear => 'One Half Year';

  @override
  String get oneYear => 'One Year';

  @override
  String get supportReplied => 'Поддержка ответила';

  @override
  String get openSupportChat => 'Открыть';

  @override
  String get deleteLocalChat => 'Удалить чат';

  @override
  String get deleteLocalChatConfirmTitle => 'Удалить локальный чат?';

  @override
  String get deleteLocalChatConfirmMessage => 'Кэшированные сообщения будут удалены с этого устройства. История на сервере сохранится. Новые ответы по-прежнему будут появляться.';

  @override
  String supportWelcomeMessage(String faqUrl) {
    return 'Добро пожаловать! Вы можете задать любой вопрос или сообщить о проблеме, например о невозможности открыть некоторые сайты. Спасибо за обратную связь!';
  }

  @override
  String get hideSessionOngoingIndicator => 'Hide Session Ongoing Indicator';

  @override
  String get showSessionOngoingIndicator => 'Show Session Ongoing Indicator';

  @override
  String get hideRealtimeUsage => 'Hide Realtime Usage';

  @override
  String get showRealtimeUsage => 'Show Realtime Usage';

  @override
  String get hideDuplicateSessions => 'Hide Duplicate Sessions';

  @override
  String get showDuplicateSessions => 'Show Duplicate Sessions';

  @override
  String get announcements => 'Уведомления';

  @override
  String get noAnnouncements => 'Пока нет объявлений';

  @override
  String get failedToLoadAnnouncements => 'Не удалось загрузить объявления';

  @override
  String get learnMore => 'Подробнее';

  @override
  String get bindToDefaultNic => 'Привязка к сети по умолчанию';

  @override
  String get bindToDefaultNicDesc => 'Привязать тесты узлов и API-трафик к сетевому интерфейсу по умолчанию. Отключите, если тесты узлов не работают. После изменения перезапустите приложение.';

  @override
  String get addRule => 'Добавить правило';

  @override
  String get ruleNameLabel => 'Название (необязательно)';

  @override
  String get routeTo => 'Направить';

  @override
  String get matchBy => 'Сопоставлять по';

  @override
  String get ruleEntriesRequired => 'Добавьте хотя бы одну запись.';

  @override
  String get noRoutingRules => 'Правил пока нет. Добавьте правило или добавьте домен, IP или приложение из журнала.';

  @override
  String get ruleDomains => 'Домены';

  @override
  String get ruleIps => 'IP-адреса';

  @override
  String get ruleApps => 'Приложения';

  @override
  String get whitelistRulesHint => 'UmiVPN используют только эти приложения, и правила маршрутизации применяются к их трафику. После изменений VPN переподключится.';

  @override
  String get whitelistVpnApps => 'Приложения, использующие VPN';

  @override
  String get chooseNode => 'Выберите узел';

  @override
  String get ruleNodeUnavailable => 'Этого узла больше нет в списке серверов. Пока вы не выберете другой узел, подходящие соединения не будут работать.';

  @override
  String get ruleNodeRequiresPlan => 'Маршрутизация через конкретный узел доступна на платном тарифе.';

  @override
  String get noRuleNodes => 'Сейчас нет доступных узлов. Попробуйте позже.';

  @override
  String get bypassVpnApps => 'Приложения в обход VPN';

  @override
  String get bypassVpnAppsDesc => 'Эти приложения совсем не используют UmiVPN, поэтому правила маршрутизации к ним не применяются. После изменений VPN переподключится.';

  @override
  String bypassVpnAppsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count приложения',
      many: '$count приложений',
      few: '$count приложения',
      one: '$count приложение',
      zero: 'Нет',
    );
    return '$_temp0';
  }

  @override
  String get deleteRuleConfirm => 'Удалить это правило?';

  @override
  String get noBypassVpnApps => 'Приложений пока нет.';

  @override
  String get manageDevices => 'Управление устройствами';

  @override
  String get devices => 'Устройства';

  @override
  String get devicesDesc => 'Устройства, использующие ваш аккаунт. Удалённое устройство отключается от VPN-серверов.';

  @override
  String get thisDevice => 'Это устройство';

  @override
  String get unknownDevice => 'Неизвестное устройство';

  @override
  String get noActiveDevices => 'Нет активных устройств.';

  @override
  String get removeDevice => 'Удалить устройство';

  @override
  String removeDeviceConfirm(String device) {
    return 'Удалить $device? Оно будет отключено от VPN.';
  }

  @override
  String get deviceRemoved => 'Устройство удалено';

  @override
  String get failedToLoadDevices => 'Не удалось загрузить устройства';
}
