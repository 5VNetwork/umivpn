// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get node => '节点';

  @override
  String get inbound => '入站';

  @override
  String get start => '启动';

  @override
  String get log => '日志';

  @override
  String get logLevel => '日志级别';

  @override
  String get settings => '设置';

  @override
  String get about => '关于';

  @override
  String get version => '版本';

  @override
  String get routing => '路由';

  @override
  String get routingRulesHint => '规则从上到下依次匹配，优先于该模式的内置规则。第一个匹配的规则决定流量去向。拖动可调整顺序。';

  @override
  String get whileList => '白名单';

  @override
  String get gfw => '黑名单';

  @override
  String get proxyAll => '全局';

  @override
  String get auto => '自动';

  @override
  String get systemProxy => '系统代理';

  @override
  String get inputManually => '手动输入';

  @override
  String get qrCode => '二维码';

  @override
  String get addNode => '添加节点';

  @override
  String get photo => '图片';

  @override
  String get clipboard => '剪贴板';

  @override
  String get protocol => '协议';

  @override
  String get add => '添加';

  @override
  String get name => '名称';

  @override
  String get domainStrategy => '域名策略';

  @override
  String get enableMux => '启用Mux';

  @override
  String get address => '地址';

  @override
  String get ipOrDomain => 'IP / 域名';

  @override
  String get port => '端口';

  @override
  String get nodeSelection => '节点选择';

  @override
  String get server => '服务器';

  @override
  String get compass => '指南';

  @override
  String get home => '主页';

  @override
  String get connecting => '连接中';

  @override
  String get connected => '已连接';

  @override
  String get changingCountry => '正在切换国家';

  @override
  String get changingInboundMode => '正在切换入站模式';

  @override
  String get disconnecting => '正在断开连接';

  @override
  String get disconnected => '未连接';

  @override
  String get subscription => '订阅';

  @override
  String get unknown => '未知';

  @override
  String get preparing => '准备中';

  @override
  String get edit => '编辑';

  @override
  String get speedTest => '速度测试';

  @override
  String get speedTestInfo => '速度测试结果并不代表真实带宽，因为每次测试仅使用 1MB 数据，实际带宽通常要高得多。这样做是为了节省流量并缩短测试时间。您应选择数值最高的位置。如需准确的带宽数据，请前往专业测速网站进行测试。';

  @override
  String get statusTest => '延迟测试';

  @override
  String get selfhost => '自建';

  @override
  String get free => '免费';

  @override
  String get reconnecting => '重连中';

  @override
  String get cancel => '取消';

  @override
  String get save => '保存';

  @override
  String get password => '密码';

  @override
  String get accountName => '用户名';

  @override
  String get delete => '删除';

  @override
  String get emptyClipboard => '剪切板为空';

  @override
  String get decodeQrCode => '无法解码二维码';

  @override
  String get proxy => '代理';

  @override
  String get direct => '直连';

  @override
  String get promote => '推广';

  @override
  String get domainsOrIps => '域名/IP';

  @override
  String get addProxyDomainIp => '添加代理域名/IP';

  @override
  String get addDirectDomainIp => '添加直连域名/IP';

  @override
  String get domain => '域名';

  @override
  String get type => '类型';

  @override
  String get invalidIp => '无效的IP';

  @override
  String get invalidCidr => '无效的CIDR';

  @override
  String get exact => '精确';

  @override
  String get regularExpression => '正则';

  @override
  String get keyword => '关键字';

  @override
  String get rootDomain => '根域名';

  @override
  String get addServer => '添加服务器';

  @override
  String get editServer => '编辑服务器';

  @override
  String get sshKey => 'SSH密钥';

  @override
  String get selectFromFile => '从文件中选择';

  @override
  String get sudoPassword => 'sudo密码';

  @override
  String get statusMonitor => '状态监控';

  @override
  String get fieldRequired => '此项不能为空';

  @override
  String get invalidPort => '端口有误';

  @override
  String get invalidAddress => '地址有误';

  @override
  String get failedToAddServer => '添加服务器失败';

  @override
  String get memory => '内存';

  @override
  String get storage => '空间';

  @override
  String get serverPubKey => '服务器公钥';

  @override
  String get serverPubKeyHelper => '如果省略,服务器在第一次连接时发来的任何公钥都会被接受,此后的连接都会使用这个公钥';

  @override
  String get failedConnectServer => '连接失败';

  @override
  String get retry => '重试';

  @override
  String get keyPassphrase => '密钥密码';

  @override
  String get showRealtimeStatus => '显示实时状态';

  @override
  String get hideRealtimeStatus => '隐藏实时状态';

  @override
  String get app => '应用';

  @override
  String get appName => '应用名称';

  @override
  String get prefix => '前缀';

  @override
  String get confirm => '确定';

  @override
  String get addToProxy => '添加到代理?';

  @override
  String get addToDirect => '添加到直连?';

  @override
  String get addToVpnBlock => '添加到“禁止VPN的网站”';

  @override
  String get vpnBlockDomains => '禁止VPN的网站';

  @override
  String get vpnBlockDomainsDesc => '部分网站会封锁 VPN 流量，请将这些网站添加到列表里，它们的流量在服务器会被特殊处理。但是，这依旧无法保证能正常访问';

  @override
  String get addVpnBlockDomain => '添加域名';

  @override
  String get vpnBlockDomainTooShort => '域名至少需要5个字符';

  @override
  String get default0 => '默认';

  @override
  String get website => '网站';

  @override
  String get endTime => '到期日';

  @override
  String get remainingData => '剩余流量';

  @override
  String get update => '更新';

  @override
  String get actions => '动作';

  @override
  String get updateInterval => '更新间隔';

  @override
  String get testArea => '地区检测';

  @override
  String get autoUpdate => '自动更新';

  @override
  String get unableToGetNodes => '获取节点失败，请复制正确格式的订阅链接后重试';

  @override
  String get unableToGetNodesEmptyClipboard => '获取节点失败，剪贴板无内容';

  @override
  String get subscriptionAddress => '订阅地址';

  @override
  String get empty => '空';

  @override
  String get invalidHttp => '无效的HTTPS地址';

  @override
  String get noNode => '无节点';

  @override
  String get failedToChangeOutboundMode => '无法设置出站选择';

  @override
  String get failedToChangeFakeDns => '设置Fake DNS失败';

  @override
  String get failedToChangeBalanceMode => '设置均衡模式失败';

  @override
  String get failedToChangeRoutingMode => '设置路由模式失败';

  @override
  String get disableInAuto => '自动模式下禁用';

  @override
  String get area => '地区';

  @override
  String get remark => '备注';

  @override
  String get remarkAddress => '备注·地址';

  @override
  String get usable => '可用';

  @override
  String get speed => '速度';

  @override
  String get latency => '延迟';

  @override
  String get selectOneOutbound => '使用';

  @override
  String get addFailedUniqueConstraint => '添加规则失败,与已有的规则冲突';

  @override
  String get enableInAuto => '自动模式下启用';

  @override
  String get showClient => '显示客户端';

  @override
  String get connect => '连接';

  @override
  String get disconnect => '断开';

  @override
  String disconnectedUnexpectedly(String reason) {
    return '连接意外断开。原因: $reason';
  }

  @override
  String get quit => '退出';

  @override
  String get iosAppRoutingNoSupport => 'iOS目前不支持应用路由';

  @override
  String get failedToChangeInboundMode => '入站模式切换失败';

  @override
  String get inboundSystemProxyDescription => '处理遵循系统代理设置的应用流量';

  @override
  String get inboundTunDescription => '处理所有应用的网络流量';

  @override
  String get language => '语言';

  @override
  String get mannual => '手动';

  @override
  String get updatedAt => '更新于';

  @override
  String min(num value) {
    final intl.NumberFormat valueNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
      
    );
    final String valueString = valueNumberFormat.format(value);

    return '$valueString分钟';
  }

  @override
  String hour(num value) {
    final intl.NumberFormat valueNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
      
    );
    final String valueString = valueNumberFormat.format(value);

    return '$valueString小时';
  }

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get contactUs => '联系我们';

  @override
  String get openSourceSoftwareNotice => '开源软件声明';

  @override
  String get copy => '复制';

  @override
  String get privacyPolicySummary => 'UmiVPN只在下方按钮开启的情况下收集诊断日志，这些日志不包含您的个人数据。详细的隐私政策请点击下方按钮查看。';

  @override
  String get diagnosticLogDoesNotContainPersonalData => '诊断日志不与您建立关联，也不包含个人数据';

  @override
  String get shareDiagnosticLogWithDeveloper => '分享诊断日志给开发者';

  @override
  String get yes => '好的';

  @override
  String get no => '不';

  @override
  String get contactUsSummary => '您可以通过以下方式联系我们。';

  @override
  String get contactUsFreely => '如果您在使用UmiVPN的过程中有任何问题，请随时联系我们。';

  @override
  String get bugAreWelcome => '欢迎向我们反馈bug和建议，谢谢!';

  @override
  String get copiedToClipboard => '已复制到剪贴板';

  @override
  String get openSourceSoftwareNoticeText => 'UmiVPN使用了以下开源项目：';

  @override
  String get sourceCodeUrl => '源码链接';

  @override
  String get email => '邮箱';

  @override
  String get verificationCode => '验证码';

  @override
  String get send => '发送';

  @override
  String get login => '登录';

  @override
  String get loginWithEmail => '邮箱登录';

  @override
  String get loginWithGoogle => '谷歌';

  @override
  String get loginWithApple => '苹果';

  @override
  String get loginWithMicrosoft => '微软';

  @override
  String get newUserTrialText => '新用户可免费试用Pro 7天';

  @override
  String get threeDayFreeTrialFirstTimeCustomers => '首次购买用户可免费试用3天';

  @override
  String get proExpiredAt => 'Pro 到期时间';

  @override
  String get lifetimeProAccount => '永久Pro账户';

  @override
  String get addGroup => '添加分组';

  @override
  String get deleteGroup => '删除分组';

  @override
  String get group => '分组';

  @override
  String get addToGroup => '添加至分组';

  @override
  String get addApp => '添加应用';

  @override
  String get noSelectedNode => '无选中节点';

  @override
  String get currentlyUsingNodes => '当前使用节点';

  @override
  String get pleaseSelectNode => '请选择一个节点';

  @override
  String get pleaseSelectSelector => '请选择一个选择器';

  @override
  String get pleaseEnterRuleName => '请输入规则名称';

  @override
  String get ruleName => '命中规则名称';

  @override
  String get matchAll => '匹配所有';

  @override
  String get ruleMatchCondition => '当所有条件成立时，规则匹配。如果条件数量为零，规则永远不会匹配。';

  @override
  String get inboundLabel => '入站';

  @override
  String get domainSet => '域名集合';

  @override
  String get appSet => '应用集合';

  @override
  String get ipSet => 'IP集合';

  @override
  String get addRouterRule => '添加路由规则';

  @override
  String get addDnsRule => '添加DNS规则';

  @override
  String get editRule => '编辑规则';

  @override
  String get addRouter => '添加路由模式';

  @override
  String get copyDefault => '复制默认';

  @override
  String get ruleOrder => '规则由上到下依次进行匹配';

  @override
  String get nodeChain => '代理链';

  @override
  String get nodeChainDesc => '选中的节点将使用以下节点组成代理链。链的最后一个节点为落地节点。';

  @override
  String get addSelector => '添加选择器';

  @override
  String get selectorNameDuplicate => '选择器名称不能重复';

  @override
  String get renameSelector => '重命名选择器';

  @override
  String get allNodes => '全部节点';

  @override
  String get partialNodes => '部分节点';

  @override
  String get nodeGroup => '节点组';

  @override
  String get lowestLatency => '最低延迟';

  @override
  String get lowLatency => '低延迟';

  @override
  String get highThroughput => '高速度';

  @override
  String get nameCannotBeEmpty => '名称不能为空';

  @override
  String get setNameDuplicate => '集合的名称不能重复';

  @override
  String get mutuallyExclusiveSetName => '互斥集合名称';

  @override
  String get include => '包含';

  @override
  String get exclude => '排除';

  @override
  String get simple => '简易';

  @override
  String get advanced => '高级';

  @override
  String get customDirect => '自定义直连';

  @override
  String get customProxy => '自定义代理';

  @override
  String get cnGames => 'CN游戏';

  @override
  String get private => '私有';

  @override
  String get gfwWithoutCustomDirect => 'GFW(不包含自定义直连)';

  @override
  String get gfwModeProxyDomains => 'GFW模式代理域名';

  @override
  String get gfwModeProxyIps => 'GFW模式代理IP';

  @override
  String get cnModeProxyDomains => 'CN模式代理域名';

  @override
  String get cnModeDirectDomains => 'CN模式直连域名';

  @override
  String get cnModeDirectIps => 'CN模式直连IP';

  @override
  String get proxyAllModeProxyDomains => '全局模式代理域名';

  @override
  String get proxyAllModeDirectDomains => '全局模式直连域名';

  @override
  String get proxyAllModeDirectIps => '全局模式直连IP';

  @override
  String get ruBlockModeProxyDomains => '俄罗斯屏蔽(全部)模式代理域名';

  @override
  String get ruBlockModeProxyIps => '俄罗斯屏蔽(全部)模式代理IP';

  @override
  String get ruBlockAllModeProxyDomains => '俄罗斯屏蔽(全部)模式代理域名';

  @override
  String get ruBlockAllModeProxyIps => '俄罗斯屏蔽(全部)模式代理IP';

  @override
  String get ipToDomain => 'IP -> 域名';

  @override
  String get proFeatureDescription => '该功能为Pro功能，升级为Pro用户即可解锁全部功能';

  @override
  String get becomePermanentPro => '永久成为Pro用户';

  @override
  String get becomePermanentProDescription => '永久成为Pro用户';

  @override
  String get tryPro => '试用Pro';

  @override
  String get newUserProTrial => '新用户可试用Pro7天';

  @override
  String get purchase => '购买';

  @override
  String get purchaseCancelled => '购买已取消';

  @override
  String get verifyingPurchase => '正在验证购买...';

  @override
  String purchaseVerificationFailed(String reason) {
    return '无法验证购买: $reason';
  }

  @override
  String ifYouHavePaid(String orderId) {
    return '如果您已支付，请不要担心，您的支付会被商店自动退款。如果有任何问题，请联系我们。订单ID: $orderId';
  }

  @override
  String get invalidPurchase => '无效购买';

  @override
  String get purchaseSuccessful => '购买成功';

  @override
  String purchaseFailed(String status) {
    return '购买失败: $status';
  }

  @override
  String get unableToConnectToStore => '无法与商店连接';

  @override
  String get testflightPurchaseNotSupported => 'TestFlight 版本不支持购买。';

  @override
  String get loginBeforePurchase => '购买前请先登录';

  @override
  String get loginBeforeRestore => '恢复购买购买前请先登录';

  @override
  String get alternativePurchase => '如购买失败，请通过其他平台或者官网购买。';

  @override
  String get upgradeToPermanentPro => '升级为永久Pro';

  @override
  String get upgrade => '升级';

  @override
  String get changePeriod => '更改周期';

  @override
  String get downgrade => '降级';

  @override
  String get caseInsensitive => '不区分大小写';

  @override
  String get startFailed => '启动失败';

  @override
  String startFailedWithReason(String reason) {
    return '启动失败: $reason';
  }

  @override
  String get startFailedReasonServiceNotInstalled => 'Service尚未安装，请先退出UmiVPN(右键点击右下角UmiVPN图标后再点击退出),然后以管理员身份重新运行UmiVPN，届时在连接过程中Service将会自动安装，或更换入站模式。';

  @override
  String get startFailedReasonNoNode => '无节点';

  @override
  String get startFailedReasonNoEnabledNode => '无启用节点，请至少启用一个节点';

  @override
  String get startFailedReasonNoSelected => '未选择节点';

  @override
  String get noServersInDesiredCountry => '抱歉，当前没有您所选国家的服务器，请更换国家';

  @override
  String failedToUpdateSub(String value) {
    return '更新订阅“$value”失败';
  }

  @override
  String get failedToAddSubscription => '添加订阅失败，此订阅已存在';

  @override
  String get tunNeedAdmin => 'TUN需要以管理员身份运行';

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

    return '成功获取$value1String个节点，失败$value2String个节点';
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

    return '成功更新$value1String个订阅，失败$value2String个订阅; 成功添加$value3String个节点，失败$value4String个节点';
  }

  @override
  String get failedToUpdateCountry => '更新地区失败';

  @override
  String get keepAlivePeriodMustBeBetween2And60 => '必须在2到60之间';

  @override
  String get showApp => '显示应用';

  @override
  String get hideApp => '隐藏应用';

  @override
  String get showSystemApps => '显示系统应用';

  @override
  String get hideSystemApps => '隐藏系统应用';

  @override
  String get doubleTapToDelete => '双击删除';

  @override
  String get method => '方法';

  @override
  String get sshKeyPath => '密钥文件路径';

  @override
  String get useCommonSshKey => '使用已有SSH密钥';

  @override
  String get addCommonSshKey => '添加SSH密钥';

  @override
  String get sshKeyContentOrPathRequired => '密钥内容或密钥文件路径不能同时为空';

  @override
  String get failedToAddCommonSshKey => '添加SSH密钥失败';

  @override
  String get failedToAddCommonSshKeyDueToDuplicateName => '添加SSH密钥失败，因为存在同名密钥';

  @override
  String get quickDeploy => '快捷部署';

  @override
  String get deploy => '部署';

  @override
  String get close => '关闭';

  @override
  String deploySuccess(String deploy, String server) {
    return '服务器$server $deploy 部署成功';
  }

  @override
  String failedToDeploy(String value) {
    return '部署失败: $value';
  }

  @override
  String get peerCertChainSHA256Hash => 'SHA256';

  @override
  String get serverCA => 'Root CA';

  @override
  String failedToInitGrpcClient(String value) {
    return '无法初始化grpc客户端: $value';
  }

  @override
  String get block => '屏蔽';

  @override
  String get failure => '失败';

  @override
  String get appKeyword => '应用关键字';

  @override
  String get sniffDomain => '嗅探域名';

  @override
  String get trafficStats => '流量统计';

  @override
  String get useSshKey => '使用SSH密钥';

  @override
  String get errorOnly => '只显示错误';

  @override
  String get all => '全部';

  @override
  String get failedToUndoBlockDns => '移除WFP设置失败，请关闭此应用，WFP设置将在应用关闭后自动移除';

  @override
  String get failedToRemoveSystemProxy => '移除系统代理失败，请手动在电脑的设置-网络和Internet-代理中移除。如不知道如何操作，请联系我们。';

  @override
  String get installingWindowsService => '正在安装服务…';

  @override
  String get windowsServiceInstalled => '服务已安装！';

  @override
  String get removeWindowsService => '移除 Windows 服务';

  @override
  String get removeWindowsServiceConfirmTitle => '移除 Windows 服务？';

  @override
  String get removeWindowsServiceConfirmMessage => '将卸载 UmiVPN 后台服务。若失败请以管理员身份运行应用。使用 TUN 连接时可能会再次自动安装服务。';

  @override
  String get removeWindowsServiceConfirm => '移除';

  @override
  String get removeWindowsServiceRequiresAdmin => '移除服务需要以管理员身份运行 UmiVPN。';

  @override
  String get windowsServiceRemoved => '已移除 Windows 服务。';

  @override
  String failedToChangeNode(String value) {
    return '切换节点失败: $value';
  }

  @override
  String get failureDetail => '失败详情';

  @override
  String get failedNodes => '失败节点';

  @override
  String get failedSub => '失败订阅';

  @override
  String get addRemark => '添加一个备注?';

  @override
  String get multiSelect => '多选';

  @override
  String get share => '分享';

  @override
  String get quickAction => '一键操作';

  @override
  String get deleteUnusable => '删除不可用节点';

  @override
  String get smallScreenPreference => '小尺寸屏幕偏好';

  @override
  String get chainProxy => '链式代理';

  @override
  String get singleNode => '单节点';

  @override
  String get multipleNodes => '多节点';

  @override
  String get balanceStrategy => '负载均衡';

  @override
  String get manualNodeMode => '手动模式';

  @override
  String get outboundMode => '出站';

  @override
  String get random => '随机';

  @override
  String get mode => '模式';

  @override
  String get balanceStrategyMemory => '记忆';

  @override
  String get selectingStrategy => '选择策略';

  @override
  String get mostThroughput => '最高速度';

  @override
  String get allOk => '可用';

  @override
  String get yourDevices => '你的设备';

  @override
  String get destination => '目的地';

  @override
  String get addNewNode => '添加新节点';

  @override
  String get useExistingNode => '使用已有节点';

  @override
  String get atLeastTwoNodes => '至少需要两个节点';

  @override
  String get advancedMode => '高级模式';

  @override
  String get simpleMode => '简单模式';

  @override
  String get rule => '规则';

  @override
  String get set => '集合';

  @override
  String get selector => '选择器';

  @override
  String get atmoicDomainSet => '域名小集合';

  @override
  String get greatDomainSet => '域名大集合';

  @override
  String get atmoicIpSet => 'IP小集合';

  @override
  String get greatIpSet => 'IP大集合';

  @override
  String get createGreatDomainSet => '创建域名大集合';

  @override
  String get editGreatDomainSet => '编辑域名大集合';

  @override
  String get createSmallDomainSet => '创建域名小集合';

  @override
  String get editSmallDomainSet => '编辑域名小集合';

  @override
  String get editGreatIpSet => '编辑IP大集合';

  @override
  String get createGreatIpSet => '创建IP大集合';

  @override
  String get editAppSet => '编辑应用集合';

  @override
  String get condition => '条件';

  @override
  String get range => '范围';

  @override
  String get account => '账户';

  @override
  String get logout => '登出';

  @override
  String get geoSiteOrGeoIPFileNotFound => '正在Geo文件...';

  @override
  String get createIpSmallSet => '创建IP小集合';

  @override
  String get editIpSmallSet => '编辑IP小集合';

  @override
  String get deleteFailed => '删除失败';

  @override
  String get deleteAccount => '删除账户';

  @override
  String get deleteAccountConfirm => '确定要删除账户吗？此操作无法撤销。如果之后使用此邮箱重新注册，新账户将无法使用免费套餐。';

  @override
  String get deleteAccountConfirmWord => '删除';

  @override
  String deleteAccountTypeConfirm(String word) {
    return '输入 $word 以确认';
  }

  @override
  String get setPassword => '设置密码';

  @override
  String get setPasswordDesc => '设置密码后，可在其他设备使用邮箱和密码登录。';

  @override
  String get newPassword => '新密码';

  @override
  String get confirmPassword => '确认密码';

  @override
  String get passwordTooShort => '密码至少需要6个字符';

  @override
  String get passwordsDoNotMatch => '两次输入的密码不一致';

  @override
  String get passwordUpdated => '密码已更新';

  @override
  String get domainSetDescription => '以下域名集合使用代理DNS服务器（默认为8.8.8.8和1.1.1.1）解析，其余域名使用直连DNS服务器（默认是物理网卡的DNS服务器，或223.5.5.5和114.114.114.114如果物理网卡的DNS服务器无法获取到）解析';

  @override
  String get routerRuleDescription => '对于每一个连接，规则由上到下依次进行匹配，一旦匹配成功，后面的规则不会在被考虑。如果没有匹配到规则，此连接将会失败';

  @override
  String get dstIpSet => '目标IP集合';

  @override
  String get ruleNameUmiVPNTestNodes => 'UmiVPN节点测试';

  @override
  String get ruleNameInternalDnsProxyGoProxy => '内部DNS CF';

  @override
  String get ruleNameInternalDnsDirectGoDirect => '内部DNS 阿里云&CF';

  @override
  String get ruleNameProxyDnsServerGoProxy => '默认代理DNS服务器';

  @override
  String get ruleNameDirectDnsServerGoDirect => '默认直连DNS服务器';

  @override
  String get ruleNameDnsHijack => 'DNS劫持:非直连域名';

  @override
  String get ruleNameCustomDirectDomain => '自定义直连域名';

  @override
  String get ruleNameCustomDirectIp => '自定义直连IP';

  @override
  String get ruleNameCustomProxyDomain => '自定义代理域名';

  @override
  String get ruleNameCustomProxyIp => '自定义代理IP';

  @override
  String get ruleNameProxyApp => '代理应用';

  @override
  String get ruleNameDirectApp => '直连应用';

  @override
  String get ruleNameCnDirectIp => 'CN模式直连IP';

  @override
  String get ruleNameDefaultProxy => '默认代理';

  @override
  String get ruleNameCnDirectDomain => 'CN模式直连域名';

  @override
  String get ruleNameGfwProxyDomain => 'GFW模式代理域名';

  @override
  String get ruleNameGfwProxyIp => 'GFW模式代理IP';

  @override
  String get ruleNameRuBlockProxyDomain => '俄罗斯屏蔽(全部)模式代理域名';

  @override
  String get ruleNameRuBlockProxyIp => '俄罗斯屏蔽(全部)模式代理IP';

  @override
  String get ruleNameRuBlockAllProxyDomain => '俄罗斯屏蔽(全部)模式代理域名';

  @override
  String get ruleNameRuBlockAllProxyIp => '俄罗斯屏蔽(全部)模式代理IP';

  @override
  String get ruleNameDefaultDirect => '默认直连';

  @override
  String get ruleNameGlobalDirectDomain => '全局模式直连域名';

  @override
  String get ruleNameGlobalDirectIp => '全局模式直连IP';

  @override
  String get addAppSet => '添加应用集合';

  @override
  String get pro => '永久Pro账户';

  @override
  String get proxyShare => '代理共享';

  @override
  String get sniff => '嗅探';

  @override
  String get proxyShareDesc => '启动VPN后开启HTTP和SOCKS入站，以使局域网内其他设备通过本机上网。（入站名称为“proxyShare”）';

  @override
  String get loginSuccess => '登录成功';

  @override
  String get emailLogin => '邮箱登录';

  @override
  String get google => '谷歌';

  @override
  String get apple => '苹果';

  @override
  String get microsoft => '微软';

  @override
  String get rateApp => '评价UmiVPN';

  @override
  String get rateAppPromptDesc => '喜欢使用 UmiVPN 吗？在 Microsoft Store 留下评价！谢谢';

  @override
  String get notNow => '不了';

  @override
  String get userConsend => '一旦登录成功，您的邮箱将存储在我们的服务器，直到您删除账户为止。这是为了提供账户登录功能所必需的个人信息。我们不会与任何第三方分享您的邮箱。您是否允许我们存储您的邮箱？';

  @override
  String get okay => '好的';

  @override
  String get disagree => '不同意';

  @override
  String get reject => '拒绝';

  @override
  String get greatSetDescription1 => '大集合由小集合或大集合组成。当判断一个域名/IP是否在集合中时，首先会考虑排除集合，如果域名在排除的集合中，则域名不在集合中。';

  @override
  String get greatSetDescription2 => '一个大集合可以有一个互斥集合。如果一个域名/IP在集合A内，则该域名/IP不在集合A的互斥集合内。';

  @override
  String get pleaseLoginFirst => '请先登录';

  @override
  String get telegram => '电报';

  @override
  String failedToDownloadGeoData(String value) {
    return '下载GeoData失败: $value';
  }

  @override
  String get doNotUse1080IOS => 'iOS上无法使用1080端口';

  @override
  String get deletedNode => '已删除的节点';

  @override
  String selectorContainsDeletedLandHandler(String value) {
    return '选择器$value使用已删除的节点作为落地节点，请删除该落地节点并重试';
  }

  @override
  String get tunIpv6Settings => 'TUN IP 设置';

  @override
  String get alwaysEnableIpv6 => '总是启用IPv6';

  @override
  String get dependsOnDefaultNic => '取决于默认物理网卡';

  @override
  String get dependsOnDefaultNicDesc => '如果默认物理网卡支持IPv6，TUN网卡也支持IPv6';

  @override
  String get tunRejectIpv6 => 'IPv6 快速回退';

  @override
  String get tunRejectIpv6Desc => '根据IP与源应用来匹配节点，当匹配到的节点不支持 IPv6 时，立即拒绝 IPv6 连接，使连接快速回退到 IPv4';

  @override
  String get ipv6UseDomain => 'IPv6 使用域名连接';

  @override
  String get ipv6UseDomainDesc => '当所选节点不支持 IPv6 时，使用嗅探到的域名代替 IPv6 地址进行连接';

  @override
  String get emptyAaaaWithoutIpv6 => 'IPv6 DNS 返回空结果';

  @override
  String get emptyAaaaWithoutIpv6Desc => '当根据域名路由到的节点不支持 IPv6 时，对该域名 IPv6（AAAA）DNS 查询返回空结果，使应用直接使用 IPv4';

  @override
  String failedToCreateAllFirstLaunch(String value) {
    return '初始化数据库失败: $value';
  }

  @override
  String failedToInsertDefaultData(String value) {
    return '数据库添加默认数据失败: $value';
  }

  @override
  String newVersionDownloadedDialog(String version) {
    return '新版本$version已下载，是否安装？';
  }

  @override
  String get skipThisVersion => '跳过此版本';

  @override
  String get install => '安装';

  @override
  String get later => '暂时不安装';

  @override
  String get autoUpdateDescription => '自动下载新版本安装包并在完成后提示您进行安装';

  @override
  String downloading(String version) {
    return '正在下载$version...';
  }

  @override
  String installFailed(String reason) {
    return '安装失败: $reason';
  }

  @override
  String get tun46SettingIpv4Only => 'IPv4';

  @override
  String get tun46SettingIpv4AndIpv6 => 'IPv4 & IPv6';

  @override
  String get ad => '广告';

  @override
  String get advancedSettingDesc => 'VPN相关设置';

  @override
  String get fakeDnsDesc => 'FakeDNS可以降低延迟。但部分网站可能无法正常访问';

  @override
  String get fakeDnsAllDomains => '所有域名使用Fake DNS';

  @override
  String get fakeDnsAllDomainsDesc => '对所有域名使用Fake DNS，而不仅是走代理的域名。切换后会重新连接';

  @override
  String get hijackAllDns => '劫持所有DNS查询';

  @override
  String get hijackAllDnsDesc => '处理所有DNS查询，而不仅是发往网卡默认DNS服务器的查询。切换后会重新连接';

  @override
  String get failedToChangeDnsHijack => '更改DNS劫持设置失败';

  @override
  String get directFallback => '直连回退';

  @override
  String get directFallbackDesc => '直连某个IP在3秒内未成功时，同时连接其域名，使用先连接成功的那个。切换后会重新连接';

  @override
  String get failedToChangeDirectFallback => '更改直连回退设置失败';

  @override
  String get proxyPorts => '本地代理端口';

  @override
  String get proxyPortRandom => '随机';

  @override
  String get proxyPortFixed => '固定';

  @override
  String get proxyPortRandomDesc => '系统代理模式下本地 HTTP 和 SOCKS 代理的端口。使用 10800（HTTP）和 10801（SOCKS），若端口被占用，将改用随机空闲端口';

  @override
  String get proxyPortFixedDesc => '系统代理模式下本地 HTTP 和 SOCKS 代理的端口。始终使用上面设置的端口，若端口被占用，可能无法连接。保存后会重新连接';

  @override
  String get proxyPortsMustDiffer => 'HTTP 和 SOCKS 端口不能相同';

  @override
  String get reset => '重置';

  @override
  String get balanceMode => '均衡模式';

  @override
  String get balanceModeDesc => '同时使用多个服务器';

  @override
  String get general => '通用';

  @override
  String get light => '亮色';

  @override
  String get dark => '暗色';

  @override
  String get system => '系统';

  @override
  String get themeMode => '主题';

  @override
  String get serverError => '服务器错误';

  @override
  String get gfwDesc => 'GFW域名/IP使用代理，其他使用直连';

  @override
  String get cnDesc => '大陆的域名/IP使用直连，其他使用代理';

  @override
  String get proxyAllDesc => '除私有地址外所有域名/IP均使用代理';

  @override
  String get whitelist => '白名单';

  @override
  String get whitelistDesc => '仅所选应用经过 UmiVPN，其他应用不走 VPN';

  @override
  String get whitelistAppsHint => '选择需要经过 UmiVPN 的应用';

  @override
  String get whitelistEmptyMessage => '请先选择需要经过 UmiVPN 的应用';

  @override
  String get whitelistRequiresTun => '白名单模式需要使用 TUN';

  @override
  String get dnsRule => 'DNS规则';

  @override
  String get dnsRuleNameGfwProxyFake => 'GFW模式代理域名A/AAAA';

  @override
  String get dnsRuleNameGfwProxy => 'GFW模式代理域名';

  @override
  String get dnsRuleNameRuBlockProxyFake => '俄罗斯屏蔽(全部)模式代理域名A/AAAA';

  @override
  String get dnsRuleNameRuBlockProxy => '俄罗斯屏蔽(全部)模式代理域名';

  @override
  String get dnsRuleNameRuBlockAllProxyFake => '俄罗斯屏蔽(全部)模式代理域名A/AAAA';

  @override
  String get dnsRuleNameRuBlockAllProxy => '俄罗斯屏蔽(全部)模式代理域名';

  @override
  String get dnsRuleNameCnProxyFake => 'CN模式代理域名A/AAAA';

  @override
  String get dnsRuleNameCnProxy => 'CN模式代理域名';

  @override
  String get dnsRuleNameProxyAllProxyFake => '全局模式代理域名A/AAAA';

  @override
  String get dnsRuleNameProxyAllProxy => '全局模式代理域名';

  @override
  String get dnsRuleNameDefaultDirect => '其余';

  @override
  String get routerRules => '路由规则';

  @override
  String get dnsRuleDesc => '对于每一个DNS请求，DNS规则从上到下依次进行匹配，一旦匹配成功，该规则所指定的DNS服务器将被用来处理该DNS请求。如果没有规则匹配，该DNS请求将被忽略。';

  @override
  String get dnsServer => 'DNS服务器';

  @override
  String get howDnsRuleMatch => '当所有条件成立或该规则没有任何条件启用时，规则匹配。';

  @override
  String get selectAtleastOneDnsServer => '请选择一个DNS服务器';

  @override
  String get dnsType => 'DNS类型';

  @override
  String get directDnsServer => '直连DNS服务器';

  @override
  String get proxyDnsServer => '代理DNS服务器';

  @override
  String get addDnsServer => '添加DNS服务器';

  @override
  String get useDefaultDnsServer => '使用物理网卡的DNS服务器。如无法获取到物理网卡的DNS服务器，使用输入的服务器';

  @override
  String get useDefaultNicDnsServer => '使用物理网卡的DNS服务器。如无法获取到物理网卡的DNS服务器，使用以下服务器：';

  @override
  String get addDnsAddressHint => '该类型支持多地址。使用“,”分隔。每一个DNS请求会被同时发往所有地址，第一个返回的结果将被采用';

  @override
  String get invalidUrl => '无效的URL';

  @override
  String get duplicateDnsServerName => 'DNS服务器名称与已有DNS服务器重复';

  @override
  String get dnsTypeConditionDesc => '被勾选时，该条件启用。只有当一个DNS请求的类型是选中的类型时，条件成立';

  @override
  String enabledConditions(num number) {
    final intl.NumberFormat numberNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
      
    );
    final String numberString = numberNumberFormat.format(number);

    return '已启用的条件: $numberString';
  }

  @override
  String get showSelector => '显示选择器';

  @override
  String get hideSelector => '隐藏选择器';

  @override
  String get showHandler => '显示节点';

  @override
  String get hideHandler => '隐藏节点';

  @override
  String get restoreIAP => '恢复购买';

  @override
  String get debugLog => '开发者日志';

  @override
  String get upload => '上传';

  @override
  String get saveToDownloadFolder => '保存至下载';

  @override
  String get saveToDownloadFolderDesc => '将日志转移至下载文件夹';

  @override
  String get debugLogDesc => '如果你在使用过程中遇到了问题，你可以打开开发者日志，然后等再次遇到问题后，点击上传将开发者日志上传给我们，这将帮助我们发现BUG。（开发者日志不会被自动上传，你需要手动点击上传按钮或者将这些日志通过电报/邮箱给我们。开发者日志会包含您的网络活动, 比如使用了哪些应用和网站。我们在处理完日志后会立刻删除日志。）上传完毕后，请关闭开发者日志并删除日志文件。';

  @override
  String get clashFormatSupported => '支持Clash Rule';

  @override
  String get network => '网络类型';

  @override
  String get source => '来源';

  @override
  String get fallbackToProxy => '回退到代理';

  @override
  String get fallbackToProxySetting => '如果直连失败，使用节点重试。如果“代理选择器”存在，它选择的节点将被使用。如果它不存在，将随机选取一个正在使用的节点。';

  @override
  String get installAsWinService => '添加UmiVPN进Windows Service';

  @override
  String get installAsWinServiceDesc => '在使用TUN前，需要将UmiVPN添加进Windows Service，点击“添加”以进行添加。';

  @override
  String get placeOnTop => '置顶';

  @override
  String get stopPlaceOnTop => '取消置顶';

  @override
  String fallbackTo(String node) {
    return '回退到 $node';
  }

  @override
  String get pingTestMethod => '延迟测试方式';

  @override
  String get pingReal => '真延迟';

  @override
  String get pingRealDesc => '拿到结果所需的时间';

  @override
  String get pingRtt => 'RTT';

  @override
  String get pingRttDesc => '到服务器的往返时间';

  @override
  String get startOnBoot => '开机自启动';

  @override
  String get startOnBootDesc => '开机时自动运行UmiVPN';

  @override
  String get alwaysOn => '保持连接';

  @override
  String get alwaysOnDesc => '在点击“连接”后，只要不点击“断开连接”，会一直保持连接状态。';

  @override
  String get checkAndUpdate => '检测并更新';

  @override
  String get noNewVersion => '无更新版本';

  @override
  String get enableSystemExtension => '请前往[系统设置->通用->登录项与扩展->网络扩展]并开启 UmiVPN SystemExtension';

  @override
  String get systemProxyPortSetting => '系统代理端口设定';

  @override
  String get randomPorts => '随机端口';

  @override
  String get staticPorts => '固定端口';

  @override
  String get whenNoDomain => '没有域名时嗅探';

  @override
  String get enable => '启用';

  @override
  String get disable => '禁用';

  @override
  String get checkUpdate => '检查更新';

  @override
  String get handlerCopiedSuccess => '复制节点成功！该节点已加入默认分组';

  @override
  String get hysteriaRejectQuic => '拒绝QUIC';

  @override
  String get syncBackup => '同步与备份';

  @override
  String get cloudSync => '云同步';

  @override
  String get cloudSyncDesc1 => '多设备间同步数据库。';

  @override
  String get cloudSyncDesc2 => '可以与谷歌FCM服务器正常通信的苹果设备和安卓设备（需装有谷歌服务）可以实现实时同步。其他设备会每5分钟同步一次。';

  @override
  String get cloudSyncDesc3 => '同步数据会在同步后自动从云端消除，如果一直没有同步，数据在云端最多保留7天。';

  @override
  String get nodeSub => '节点/订阅';

  @override
  String get routeSetDNSSelector => '规则/集合/选择器/DNS';

  @override
  String get selectorSetting => '选择器设定';

  @override
  String get serverKey => '服务器/密钥';

  @override
  String get lanSync => '局域网同步';

  @override
  String get sync => '同步';

  @override
  String get conditaionWarn1 => '多数情况下，域名条件和IP条件不应该同时存在。同时存在时，只有当一个请求既有域名信息，也有IP信息的时候，该规则才有可能命中。';

  @override
  String get setName => '集合名称';

  @override
  String get addSet => '添加集合';

  @override
  String get domainIpAppConditionDesc => '当请求的域名/IP/应用在下面任何集合中时，该规则匹配。';

  @override
  String get backup => '数据库备份';

  @override
  String get autoBackup => '自动备份';

  @override
  String get autoBackupDesc => '备份数据库到云端，频率为每天1次。';

  @override
  String get currentBackup => '当前备份';

  @override
  String get uploadDb => '上传';

  @override
  String get restoreDb => '恢复';

  @override
  String get deleteCloudDb => '删除云端数据库';

  @override
  String get uploadDbSuccess => '上传数据库成功';

  @override
  String get restoreDbSuccess => '恢复数据库成功';

  @override
  String get deleteDbSuccess => '删除成功';

  @override
  String get gridView => '网格视图';

  @override
  String get listView => '列表视图';

  @override
  String get sort => '排序';

  @override
  String get clear => '清除';

  @override
  String get fallbackRetryDomain => '回退到域名';

  @override
  String get fallbackRetryDomainDesc => '如果代理连接使用IP目标，并且由于I/O超时而失败（这可能是因为DNS污染），则使用域名作为目标并重试。连接的嗅探域名将被首先使用，如果它不存在，则使用IP-to-域名。';

  @override
  String get backupPasswordDesc => '用于加密数据库。只有有这个密码的设备才可以恢复备份。密码加密储存在本地。';

  @override
  String get syncPasswordDesc => '用于加密同步数据。只有有这个密码的设备才可以同步数据。密码加密储存在本地。';

  @override
  String get addDomainIpAppSet => '添加域名/应用/IP集合';

  @override
  String get unsaved => '尚未保存';

  @override
  String get rememberPasswordInMemory => '在内存中记住 sudo 密码';

  @override
  String get doNotShowAgain => 'Do not show again';

  @override
  String get rpmTunNotice => 'When TUN is on, Reverse Path Forwarding mode will be set to Loose(2) and reset to what it was when disconnect. You can go to the following website to learn about Reverse Path Forwarding';

  @override
  String get internalDnsDesc => '内部DNS服务器用于在出站拨号时解析域名。有两个，一个叫“internal-dns-proxy”，默认模式下它使用代理选择器连接到1.1.1.1；另一个叫“internal-dns-direct”，默认模式下直连223.5.5.5和1.1.1.1。解析域名时会先使用internal-dns-direct，如果失败，则使用internal-dns-proxy，如果它也没有返回结果，那么就使用系统DNS';

  @override
  String get nodeSetDesc => '\"__node__\"为包含所有节点域名/IP的域名小集合/IP小集合。它主要被用于让UmiVPN节点测试走直连。节点域名包括它的地址和SNI';

  @override
  String get dnsNameDesc => 'DNS服务器名称可以在入站条件那里引用，以指定它所使用的节点。';

  @override
  String get directAppSetDesc => '在安卓上，直连应用集合内的应用不会经过UmiVPN（Split Tunnel）';

  @override
  String get deleteDebugLogs => '删除日志文件';

  @override
  String get conditionDesc => '当一个连接没有IP信息时，IP条件不会成立，因此规则不会匹配。同样，当一个连接没有域名信息时，域名条件不会成立，因此规则也不会匹配。';

  @override
  String get lookupEch => '查询ECH';

  @override
  String get lookupEchDesc => '如果启用且上面的ECH Config为空，则从DNS服务器查找ECH Config, 如果查询成功，使用ECH，否则不使用ECH。';

  @override
  String get adWanted => '发布广告';

  @override
  String get basicQuickDeployTitle => '双核四协议';

  @override
  String get basicQuickDeploySummary => '部署Xray、Hysteria核心和四个常用协议';

  @override
  String get basicQuickDeployDetails => '安装Xray-core以及Hysteria，并且部署以下四个入站。如果服务器已安装Xray或Hysteria，原有配置将被替换。如果服务器未开启BBR，开启BBR。';

  @override
  String get basicQuickDeployContent1 => 'Vmess 五个随机端口';

  @override
  String get basicQuickDeployContent2 => 'Shadowsocks 五个随机端口';

  @override
  String get basicQuickDeployContent3 => 'Hysteria 443端口';

  @override
  String get basicQuickDeployContent4 => 'Vless-XTLS-Vision 443端口';

  @override
  String get masqueradeQuickDeployTitle => 'Reality/XHTTP';

  @override
  String get masqueradeQuickDeploySummary => '安装Xray-core并部署Reality/XHTTP入站。如果服务器已安装Xray，原有配置将被替换。如果服务器未开启BBR，开启BBR。';

  @override
  String get masqueradeQuickDeployDetails => '安装Xray-core，并部署Reality/XHTTP入站。如果服务器已安装Xray，原有配置将被替换。如果服务器未开启BBR，开启BBR。';

  @override
  String fatalError(String error) {
    return '发生错误。请重启UmiVPN。错误: $error';
  }

  @override
  String get exit => '退出';

  @override
  String get info => '说明';

  @override
  String get selectAtleastOneSelector => '请选择至少一个选择器';

  @override
  String get addRouteMode => '添加路由模式';

  @override
  String get setNameProxyApp => 'Proxy';

  @override
  String get setNameDirectApp => 'Direct';

  @override
  String get defaultSelectorTag => '代理';

  @override
  String get selectAtleastOneNode => '请选择至少一个节点';

  @override
  String insertDefaultError(String error) {
    return '添加默认路由模式失败，请重启客户端后在路由页面点击添加。失败原因：$error';
  }

  @override
  String get pleaseSelectARoutingMode => '请选择一个路由模式';

  @override
  String get addRouteModeNotice => '点击“+”按钮添加路由模式。';

  @override
  String get freeUserCannotUseCustomRoutingMode => '免费用户无法使用自定义路由模式。请选择一个默认路由模式。您可以在路由界面添加默认路由模式。';

  @override
  String get defaultRouteModes => '默认路由模式';

  @override
  String get custom => '自定义';

  @override
  String get geositeUrlDesc => '如果为空，LoyalSoldier提供的geosite.dat将被使用';

  @override
  String get geoUrlDesc => '如果为空，LoyalSoldier提供的geoip.dat将被使用';

  @override
  String get ruBlocked => '俄罗斯屏蔽';

  @override
  String get ruBlockedDesc => '俄罗斯屏蔽的域名/IP使用代理，其他使用直连';

  @override
  String get ruBlockedAll => '俄罗斯屏蔽(全部)';

  @override
  String get ruBlockedAllDesc => '所有已知在俄罗斯被屏蔽的域名/IP使用代理，其他使用直连';

  @override
  String get dnsServerProxy => '代理DNS服务器';

  @override
  String get dnsServerDirect => '直连DNS服务器';

  @override
  String get sniffDomainForIpConnection => '如果连接使用IP目标，嗅探域名';

  @override
  String get resolveDomain => '对于目标为域名的连接，使用DNS查询IP，当每一个解析出来的IP都在指定的CIDR集合内时，该条件成立';

  @override
  String get skipSniff => '不嗅探';

  @override
  String get resolve => '解析域名';

  @override
  String get skipResolve => '不解析域名';

  @override
  String get describeTheProblem => '请描述您遇到的问题，如果您已于客服沟通，可以不填';

  @override
  String get debugLogNotAvailable => '开发者日志功能在非商店版本中不可用';

  @override
  String get useBloomFilter => '在iOS上使用Bloom Filter';

  @override
  String get useBloomFilterDesc => 'Bloom Filter可以减少内存使用，但是会有小概率（1%）的误判：不在集合中的域名可能会被误判为在集合中。';

  @override
  String get addFromClashRuleFiles => '选择Clash规则文件';

  @override
  String get selectFromInstalledApps => '选择已安装的应用';

  @override
  String get ipToDomainDesc => 'IP -> Domain是最近DNS历史记录中获取的，由于许多域名可以解析到相同的IP，它可能不是实际的域名。';

  @override
  String get followingAiTranslated => '以下语言由AI翻译，可能不准确。';

  @override
  String get addToDefault => '添加到默认';

  @override
  String get managePlan => '管理套餐';

  @override
  String get managePlanDesc => '更换套餐、取消订阅、重新订阅';

  @override
  String get availablePlans => '可用套餐';

  @override
  String get currentPlan => '当前套餐';

  @override
  String get dontCancelSubscription => '不取消订阅';

  @override
  String get cancelSubscription => '取消订阅';

  @override
  String get manageSubscription => '管理订阅';

  @override
  String get noTokenFound => '未找到令牌';

  @override
  String get subscriptionReactivated => '订阅已重新激活';

  @override
  String get subscriptionCancelled => '订阅已取消';

  @override
  String get couldNotOpenCustomerPortal => '无法打开客户门户';

  @override
  String get noPortalUrlReceived => '未收到门户URL';

  @override
  String failedToOpenCustomerPortal(String errorMessage) {
    return '打开客户门户失败: $errorMessage';
  }

  @override
  String get couldNotOpenPlayStoreSubscriptions => '无法打开Play商店订阅';

  @override
  String get couldNotOpenAppStoreSubscriptions => '无法打开订阅管理。请前往设置 > [您的姓名] > 订阅来管理您的订阅。';

  @override
  String get cannotDeleteAccountWithActiveSubscription => '您在有活动订阅时无法删除账户。请先取消您的订阅。';

  @override
  String get visitOfficialWebsite => '访问官方网站';

  @override
  String get noPlansAvailable => '没有可用套餐';

  @override
  String get noPricingOptionsAvailable => '此套餐没有可用的价格选项';

  @override
  String get priceIdNotAvailable => '此套餐的价格ID不可用';

  @override
  String get noAuthenticationTokenFound => '未找到身份验证令牌';

  @override
  String get couldNotOpenCheckoutUrl => '无法打开结账URL';

  @override
  String get noCheckoutUrlReceived => '未收到结账URL';

  @override
  String failedToCreateCheckoutSession(String errorMessage) {
    return '创建结账会话失败: $errorMessage';
  }

  @override
  String get monthlyTraffic => '月度流量';

  @override
  String get unlimitedData => '无限流量';

  @override
  String get currentLocation => '位置';

  @override
  String get currentLocationUnavailable => '当前位置不可用，请选择其他位置。';

  @override
  String get jumpToSelected => '跳转到已选';

  @override
  String get selectLocation => '选择地区';

  @override
  String get showRealtimeLogs => '显示实时日志';

  @override
  String get byArea => '按地区';

  @override
  String get byServer => '按服务器';

  @override
  String get byHandler => '按节点';

  @override
  String handlerCount(int count) {
    return '$count 个节点';
  }

  @override
  String get noHandlersMessage => '抱歉，当前没有符合条件的节点。请更换位置或稍后再试。';

  @override
  String get expired => '已过期';

  @override
  String get today => '今天';

  @override
  String get tomorrow => '明天';

  @override
  String days(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
      
    );
    final String countString = countNumberFormat.format(count);

    return '$countString天';
  }

  @override
  String get areYouSureReactivate => '您确定要重新激活吗？';

  @override
  String get areYouSureCancel => '您确定要取消订阅吗？';

  @override
  String get subscriptionCancelDialogBody => '取消后，您将继续享有本次账单周期结束前的访问权限。';

  @override
  String get subscriptionCancelDialogStripeReactivationInfo => '您可以随时重新激活订阅。';

  @override
  String get failedToReactivateSubscription => '无法重新激活订阅';

  @override
  String get failedToCancelSubscription => '无法取消订阅';

  @override
  String get cancelled => '不续订';

  @override
  String get dataRefresh => '刷新节点';

  @override
  String get renewalDate => '续订日期';

  @override
  String get endDate => '结束日期';

  @override
  String get subscribe => '订阅';

  @override
  String get current => '当前';

  @override
  String get selectBillingPeriod => '选择计费周期';

  @override
  String get subscriptionBillingNotice => '银联卡可能无法支付。这是订阅服务，每个计费周期会自动扣费。您可以随时取消。';

  @override
  String get activeSubscriptionFound => '发现活动订阅';

  @override
  String get activeSubscriptionFoundMessage => '您已经有一个源自其他系统的订阅。在订阅新套餐之前，请先取消您当前的订阅。';

  @override
  String get warningExistingSubscription => '警告：现有订阅';

  @override
  String get warningExistingSubscriptionMessage => '您当前有一个已取消但尚未结束的订阅。现在订阅新套餐将导致您失去现有订阅的权益，即使它尚未结束。';

  @override
  String get loginRequired => '需要登录';

  @override
  String get loginRequiredMessage => '购买订阅前请先登录。';

  @override
  String get failedToLoadPlans => '加载套餐失败';

  @override
  String get failedToLoadPlansMessage => '请访问我们的网站查看可用套餐。';

  @override
  String get copyDatabase => '复制数据库';

  @override
  String get fromClipboard => '从剪贴板';

  @override
  String get selectQrCode => '选择二维码';

  @override
  String get youtube => 'YouTube';

  @override
  String get perMonth => '每月';

  @override
  String get perQuarter => '每季度';

  @override
  String get perHalfYear => '每半年';

  @override
  String get perYear => '每年';

  @override
  String willRenewTo(String plan, String period) {
    return '更新时套餐将变为 $plan ($period)';
  }

  @override
  String get securelyConnected => '已连接';

  @override
  String get versionTooOld => '版本过旧';

  @override
  String get versionTooOldMessage => '您的应用程序版本过旧。请升级到最新版本以继续。';

  @override
  String get noServers => '没有服务器';

  @override
  String get noServersMessage => '抱歉，没有匹配到满足您要求的服务器。请更换位置为自动或稍后再试。';

  @override
  String get selectRouteMode => '选择路由模式';

  @override
  String get welcomeToUmiVPN => '欢迎使用 UmiVPN！';

  @override
  String get gotIt => '知道了';

  @override
  String get enableAppOpenAds => '返回应用广告';

  @override
  String get enableAppOpenAdsDesc => '开启后连接最大时长为 30 分钟，（而非 15 分钟）。打开UmiVPN时会显示广告。';

  @override
  String get showHomeAds => '首页广告';

  @override
  String get showHomeAdsDesc => '在首页显示推广广告。如果不想看到，可以关闭。';

  @override
  String get noTorrect => '无法种子下载';

  @override
  String get noTorrectDesc => 'UmiVPN无法用于下载种子，种子下载流量不会通过UmiVPN隧道传输。它们的流量会直接进入到公共互联网';

  @override
  String get privacy0 => '电子邮件地址';

  @override
  String get privacy0Desc => '用于账户创建和身份验证';

  @override
  String get privacy1 => 'Google 账户显示名称（如果使用 Google 登录';

  @override
  String get privacy1Desc => '用于提供谷歌登录服务';

  @override
  String get privacy3 => '使用了多少流量';

  @override
  String get privacy3Desc => '用于提供流量统计, 衡量套餐定价, 防止滥用';

  @override
  String get privacy4 => '登录设备数量';

  @override
  String get privacy4Desc => '用于防止账户共享';

  @override
  String get privacy5 => '使用VPN的时长';

  @override
  String get privacy5Desc => '用于防止违反服务条款的滥用行为';

  @override
  String get privacy6 => '设备型号';

  @override
  String get privacy6Desc => '用于防止账户共享';

  @override
  String get privacyAssurance0 => '我们不收集其他个人信息，比如浏览历史、IP地址等。';

  @override
  String get privacyAssurance1 => '我们不会向第三方出售、交易或出租您的个人信息。';

  @override
  String get personalDataWeCollect => '我们收集的个人数据：';

  @override
  String get vpnServiceDesc => 'UmiVPN利用VPNService使您的上网体验更加安全，私密与稳定。在使用VPNService的过程中，我们会根据您的IP地址来为您提供最优服务器，我们不会分享或储存您的IP地址。';

  @override
  String get directAppTipTitle => '直连应用集';

  @override
  String get directAppTipDesc => '建议将不需要走 VPN 的应用添加到直连应用集，以获得更好的性能和续航。';

  @override
  String get viewDirectAppTutorial => '查看教程';

  @override
  String get tutorial => '教程';

  @override
  String get autoCheck => 'Automatically Check New Version';

  @override
  String get autoCheckDesc => 'Automatically check for newer versions and remind you when there is one';

  @override
  String failedToFetchProfile(String error) {
    return 'Failed to fetch profile $error';
  }

  @override
  String get noDataRemaining => '本月剩余数据已用完';

  @override
  String get saved => '已保存';

  @override
  String get androidDirectAppDescription => '安卓上，精确类型的应用不会经过UmiVPN';

  @override
  String get oneTimePurchase => '一次性购买';

  @override
  String get oneMonth => '一个月';

  @override
  String get oneQuarter => '一个季度';

  @override
  String get oneHalfYear => '半年';

  @override
  String get oneYear => '一年';

  @override
  String get supportReplied => '客服已回复';

  @override
  String get openSupportChat => '打开';

  @override
  String get deleteLocalChat => '删除聊天';

  @override
  String get deleteLocalChatConfirmTitle => '删除本地聊天？';

  @override
  String get deleteLocalChatConfirmMessage => '将清除本设备上缓存的消息，不会删除服务器上的记录(服务端的记录通常会在7天内自动删除)。之后的新回复仍会显示。';

  @override
  String supportWelcomeMessage(String faqUrl) {
    return '欢迎！您可以随时提问、反馈情况（例如无法访问某些网站）。感谢您的反馈！（通常会在24小时内回复）。您也可以访问我们的网站查看常见问题的解答：$faqUrl';
  }

  @override
  String get hideSessionOngoingIndicator => '隐藏会话进行中指示器';

  @override
  String get showSessionOngoingIndicator => '显示会话进行中指示器';

  @override
  String get hideRealtimeUsage => '隐藏实时用量';

  @override
  String get showRealtimeUsage => '显示实时用量';

  @override
  String get hideDuplicateSessions => '隐藏重复会话';

  @override
  String get showDuplicateSessions => '显示重复会话';

  @override
  String get announcements => '通知';

  @override
  String get noAnnouncements => '暂无通知';

  @override
  String get failedToLoadAnnouncements => '加载通知失败';

  @override
  String get learnMore => '了解更多';

  @override
  String get bindToDefaultNic => '绑定默认网卡';

  @override
  String get bindToDefaultNicDesc => '将节点测试和 API 流量绑定到默认网络接口。如果遇到节点测试全部失败的问题，请关闭此选项。更改后需重启应用。';

  @override
  String get addRule => '添加规则';

  @override
  String get ruleNameLabel => '名称（可选）';

  @override
  String get routeTo => '流量去向';

  @override
  String get matchBy => '匹配方式';

  @override
  String get ruleEntriesRequired => '请至少添加一项。';

  @override
  String get noRoutingRules => '暂无规则。点击添加，或在日志中添加域名、IP或应用。';

  @override
  String get ruleDomains => '域名';

  @override
  String get ruleIps => 'IP';

  @override
  String get ruleApps => '应用';

  @override
  String get whitelistRulesHint => '只有这些应用使用 UmiVPN，分流规则作用于它们的流量。修改后 VPN 会重新连接。';

  @override
  String get whitelistVpnApps => '使用 VPN 的应用';

  @override
  String get chooseNode => '选择节点';

  @override
  String get ruleNodeUnavailable => '该节点已不在服务器列表中。在你选择其他节点前，匹配的连接将失败。';

  @override
  String get ruleNodeRequiresPlan => '分流到指定节点需要付费套餐。';

  @override
  String get noRuleNodes => '暂无可用节点，请稍后再试。';

  @override
  String get bypassVpnApps => '不使用 VPN 的应用';

  @override
  String get bypassVpnAppsDesc => '这些应用完全不使用 UmiVPN，分流规则对它们无效。修改后 VPN 会重新连接。';

  @override
  String bypassVpnAppsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个应用',
      zero: '无',
    );
    return '$_temp0';
  }

  @override
  String get deleteRuleConfirm => '删除此规则？';

  @override
  String get noBypassVpnApps => '暂无应用。';

  @override
  String get manageDevices => '管理设备';

  @override
  String get devices => '设备';

  @override
  String get devicesDesc => '正在使用您账户的设备。移除设备会将其从 VPN 服务器断开。';

  @override
  String get thisDevice => '本设备';

  @override
  String get unknownDevice => '未知设备';

  @override
  String get noActiveDevices => '没有活跃的设备。';

  @override
  String get removeDevice => '移除设备';

  @override
  String removeDeviceConfirm(String device) {
    return '移除 $device？它将与 VPN 断开连接。';
  }

  @override
  String get deviceRemoved => '设备已移除';

  @override
  String get failedToLoadDevices => '加载设备失败';
}
