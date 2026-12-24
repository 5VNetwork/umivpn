// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get node => 'Node';

  @override
  String get inbound => 'Inbound';

  @override
  String get start => 'Start';

  @override
  String get log => 'Log';

  @override
  String get logLevel => 'Log Level';

  @override
  String get settings => 'Settings';

  @override
  String get about => 'About';

  @override
  String get version => 'Version';

  @override
  String get routing => 'Routing';

  @override
  String get routingRulesHint => 'Rules are checked from top to bottom, before the built-in rules of the mode. The first rule that matches decides where the traffic goes. Drag to reorder.';

  @override
  String get whileList => 'CN';

  @override
  String get gfw => 'GFW';

  @override
  String get proxyAll => 'Proxy All';

  @override
  String get auto => 'Auto';

  @override
  String get systemProxy => 'System Proxy';

  @override
  String get inputManually => 'Input Manually';

  @override
  String get qrCode => 'QR Code';

  @override
  String get addNode => 'Add Node';

  @override
  String get photo => 'Photo';

  @override
  String get clipboard => 'Clipboard';

  @override
  String get protocol => 'Protocol';

  @override
  String get add => 'Add';

  @override
  String get name => 'Name';

  @override
  String get domainStrategy => 'Domain Strategy';

  @override
  String get enableMux => 'Enable Mux';

  @override
  String get address => 'Address';

  @override
  String get ipOrDomain => 'IP / Domain';

  @override
  String get port => 'Port';

  @override
  String get nodeSelection => 'Node Selection';

  @override
  String get server => 'Server';

  @override
  String get compass => 'Compass';

  @override
  String get home => 'Home';

  @override
  String get connecting => 'Connecting';

  @override
  String get connected => 'Connected';

  @override
  String get changingCountry => 'Changing country';

  @override
  String get changingInboundMode => 'Changing inbound';

  @override
  String get disconnecting => 'Disconnecting';

  @override
  String get disconnected => 'Disconnected';

  @override
  String get subscription => 'Subscription';

  @override
  String get unknown => 'Unknown';

  @override
  String get preparing => 'Preparing';

  @override
  String get edit => 'Edit';

  @override
  String get speedTest => 'Speed Test';

  @override
  String get speedTestInfo => 'The speed test result does not show your real bandwidth, since it only uses 1MB of data per test. The actual bandwidth is usually much higher. We do this to save data usage and reduce test time. You should choose the location with the highest value. If you want an accurate bandwidth measurement, please use a speed test website.';

  @override
  String get statusTest => 'Latency Test';

  @override
  String get selfhost => 'Selfhost';

  @override
  String get free => 'Free';

  @override
  String get reconnecting => 'Reconnecting';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get password => 'Password';

  @override
  String get accountName => 'Account Name';

  @override
  String get delete => 'Delete';

  @override
  String get emptyClipboard => 'Empty clipboard';

  @override
  String get decodeQrCode => 'Failed to decode QR code';

  @override
  String get proxy => 'Proxy';

  @override
  String get direct => 'Direct';

  @override
  String get promote => 'Promotion';

  @override
  String get domainsOrIps => 'Domains/IPs';

  @override
  String get addProxyDomainIp => 'Add Proxy Domain/IP';

  @override
  String get addDirectDomainIp => 'Add Direct Domain/IP';

  @override
  String get domain => 'Domain';

  @override
  String get type => 'Type';

  @override
  String get invalidIp => 'Invalid IP';

  @override
  String get invalidCidr => 'Invalid CIDR';

  @override
  String get exact => 'Exact';

  @override
  String get regularExpression => 'Regular Expression';

  @override
  String get keyword => 'Keyword';

  @override
  String get rootDomain => 'Root Domain';

  @override
  String get addServer => 'Add Server';

  @override
  String get editServer => 'Edit Server';

  @override
  String get sshKey => 'SSH Key';

  @override
  String get selectFromFile => 'Select From File';

  @override
  String get sudoPassword => 'Sudo Password';

  @override
  String get statusMonitor => 'Status Monitor';

  @override
  String get fieldRequired => 'Field Required';

  @override
  String get invalidPort => 'Invalid Port';

  @override
  String get invalidAddress => 'Invalid Address';

  @override
  String get failedToAddServer => 'Failed to add server';

  @override
  String get memory => 'Memory';

  @override
  String get storage => 'Storage';

  @override
  String get serverPubKey => 'Server Public Key';

  @override
  String get serverPubKeyHelper => 'If not filled, any public key sent by the server on the first connection will be accepted, then the public key will be used on the future connections.';

  @override
  String get failedConnectServer => 'Failed to connect';

  @override
  String get retry => 'Retry';

  @override
  String get keyPassphrase => 'Key Passphrase';

  @override
  String get showRealtimeStatus => 'Show Realtime Status';

  @override
  String get hideRealtimeStatus => 'Hide Realtime Status';

  @override
  String get app => 'App';

  @override
  String get appName => 'App Name';

  @override
  String get prefix => 'Prefix';

  @override
  String get confirm => 'Confirm';

  @override
  String get addToProxy => 'Add to Proxy?';

  @override
  String get addToDirect => 'Add to Direct?';

  @override
  String get addToVpnBlock => 'Add to \"Block VPN websites\"';

  @override
  String get vpnBlockDomains => 'Block VPN websites';

  @override
  String get vpnBlockDomainsDesc => 'Websites that block VPN traffic will be specially handled in our VPN servers. However, this does not guarantee normal access.';

  @override
  String get addVpnBlockDomain => 'Add domain';

  @override
  String get vpnBlockDomainTooShort => 'Domain must be at least 5 characters';

  @override
  String get default0 => 'Default';

  @override
  String get website => 'Website';

  @override
  String get endTime => 'End Time';

  @override
  String get remainingData => 'Remaining Data';

  @override
  String get update => 'Update';

  @override
  String get actions => 'Actions';

  @override
  String get updateInterval => 'Update Interval';

  @override
  String get testArea => 'Test Area';

  @override
  String get autoUpdate => 'Auto Update';

  @override
  String get unableToGetNodes => 'Failed to get nodes, your pasteboard does not contain a subscription url that UmiVPN can parse';

  @override
  String get unableToGetNodesEmptyClipboard => 'Failed to get nodes, clipboard is empty';

  @override
  String get subscriptionAddress => 'Subscription Address';

  @override
  String get empty => 'Empty';

  @override
  String get invalidHttp => 'Invalid HTTPS URL';

  @override
  String get noNode => 'No Node';

  @override
  String get failedToChangeOutboundMode => 'Failed to change outbound mode';

  @override
  String get failedToChangeFakeDns => 'Failed to change fake dns';

  @override
  String get failedToChangeBalanceMode => 'Failed to change balance mode';

  @override
  String get failedToChangeRoutingMode => 'Failed to change routing mode';

  @override
  String get disableInAuto => 'Disable in auto mode';

  @override
  String get area => 'Area';

  @override
  String get remark => 'Remark';

  @override
  String get remarkAddress => 'Remark & Address';

  @override
  String get usable => 'Usable';

  @override
  String get speed => 'Speed';

  @override
  String get latency => 'Latency';

  @override
  String get selectOneOutbound => 'Select';

  @override
  String get addFailedUniqueConstraint => 'Addition failed because the rule confilcts with an existing rule.';

  @override
  String get enableInAuto => 'Enable in auto mode';

  @override
  String get showClient => 'Show Client';

  @override
  String get connect => 'Connect';

  @override
  String get disconnect => 'Disconnect';

  @override
  String disconnectedUnexpectedly(String reason) {
    return 'Disconnected unexpectedly. Reason: $reason';
  }

  @override
  String get quit => 'Quit';

  @override
  String get iosAppRoutingNoSupport => 'App-based routing is currently not supported on iOS';

  @override
  String get failedToChangeInboundMode => 'Failed to change inbound';

  @override
  String get inboundSystemProxyDescription => 'Handle network traffic from apps that obey system proxy settings';

  @override
  String get inboundTunDescription => 'Handle network traffic from all apps';

  @override
  String get language => 'Language';

  @override
  String get mannual => 'Manual';

  @override
  String get updatedAt => 'Updated at';

  @override
  String min(num value) {
    final intl.NumberFormat valueNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
      
    );
    final String valueString = valueNumberFormat.format(value);

    String _temp0 = intl.Intl.pluralLogic(
      value,
      locale: localeName,
      other: 'Minutes',
      one: 'Minute',
      zero: 'Minutes',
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
      other: 'Hours',
      one: 'Hour',
      zero: 'Hours',
    );
    return '$valueString $_temp0';
  }

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get contactUs => 'Contact Us';

  @override
  String get openSourceSoftwareNotice => 'Open Source Software Notice';

  @override
  String get copy => 'Copy';

  @override
  String get privacyPolicySummary => 'UmiVPN only collects diagnostic logs if the switch button below is on. These logs do not contain personal data. Please click the button below to view the detailed privacy policy.';

  @override
  String get diagnosticLogDoesNotContainPersonalData => 'Diagnostic logs does not link to you, and does not contain personal data';

  @override
  String get shareDiagnosticLogWithDeveloper => 'Share diagnostic logs with developers';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get contactUsSummary => 'You can contact us by the following ways. Thank you!';

  @override
  String get contactUsFreely => 'If you have any questions, please contact us.';

  @override
  String get bugAreWelcome => 'Bug reports and suggestions are welcome, thanks very much!';

  @override
  String get copiedToClipboard => 'Copied to clipboard';

  @override
  String get openSourceSoftwareNoticeText => 'UmiVPN uses the following open-source projects:';

  @override
  String get sourceCodeUrl => 'URL to source code';

  @override
  String get email => 'Email';

  @override
  String get verificationCode => 'Verification Code';

  @override
  String get send => 'Send';

  @override
  String get login => 'Login';

  @override
  String get loginWithEmail => 'Email Login';

  @override
  String get loginWithGoogle => 'Google';

  @override
  String get loginWithApple => 'Apple';

  @override
  String get loginWithMicrosoft => 'Microsoft';

  @override
  String get newUserTrialText => 'New users can try Pro for 7 days for free';

  @override
  String get threeDayFreeTrialFirstTimeCustomers => '3-day free trial for first-time customers';

  @override
  String get proExpiredAt => 'Pro Expiry';

  @override
  String get lifetimeProAccount => 'Lifetime Pro Account';

  @override
  String get addGroup => 'Add Group';

  @override
  String get deleteGroup => 'Delete Group';

  @override
  String get group => 'Group';

  @override
  String get addToGroup => 'Add to Group';

  @override
  String get addApp => 'Add App';

  @override
  String get noSelectedNode => 'No selected node';

  @override
  String get currentlyUsingNodes => 'Currently Using Nodes';

  @override
  String get pleaseSelectNode => 'Please select a node';

  @override
  String get pleaseSelectSelector => 'Please select a selector';

  @override
  String get pleaseEnterRuleName => 'Please enter rule name';

  @override
  String get ruleName => 'Matched Rule Name';

  @override
  String get matchAll => 'Match All';

  @override
  String get ruleMatchCondition => 'When all conditions are met, the rule matches. If there are zero conditions, the rule will never match.';

  @override
  String get inboundLabel => 'Inbound';

  @override
  String get domainSet => 'Domain Set';

  @override
  String get appSet => 'App Set';

  @override
  String get ipSet => 'IP Set';

  @override
  String get addRouterRule => 'Add Router Rule';

  @override
  String get addDnsRule => 'Add DNS Rule';

  @override
  String get editRule => 'Edit Rule';

  @override
  String get addRouter => 'Add Route Mode';

  @override
  String get copyDefault => 'Copy Default';

  @override
  String get ruleOrder => 'Rules are matched from top to bottom';

  @override
  String get nodeChain => 'Node Chain';

  @override
  String get nodeChainDesc => 'Nodes selected will use the following nodes in a node chain. The last node in the chain is the landing node.';

  @override
  String get addSelector => 'Add Selector';

  @override
  String get selectorNameDuplicate => 'Selector name cannot be duplicated';

  @override
  String get renameSelector => 'Rename Selector';

  @override
  String get allNodes => 'All Nodes';

  @override
  String get partialNodes => 'Partial Nodes';

  @override
  String get nodeGroup => 'Node Group';

  @override
  String get lowestLatency => 'Lowest Latency';

  @override
  String get lowLatency => 'Low Latency';

  @override
  String get highThroughput => 'High Speed';

  @override
  String get nameCannotBeEmpty => 'Name cannot be empty';

  @override
  String get setNameDuplicate => 'Set name cannot be duplicated';

  @override
  String get mutuallyExclusiveSetName => 'Mutually Exclusive Set Name';

  @override
  String get include => 'Include';

  @override
  String get exclude => 'Exclude';

  @override
  String get simple => 'Simple';

  @override
  String get advanced => 'Advanced';

  @override
  String get customDirect => 'Custom Direct';

  @override
  String get customProxy => 'Custom Proxy';

  @override
  String get cnGames => 'CN Games';

  @override
  String get private => 'Private';

  @override
  String get gfwWithoutCustomDirect => 'GFW (without custom direct)';

  @override
  String get gfwModeProxyDomains => 'GFW Mode Proxy Domains';

  @override
  String get gfwModeProxyIps => 'GFW Mode Proxy IPs';

  @override
  String get cnModeProxyDomains => 'CN Mode Proxy Domains';

  @override
  String get cnModeDirectDomains => 'CN Mode Direct Domains';

  @override
  String get cnModeDirectIps => 'CN Mode Direct IPs';

  @override
  String get proxyAllModeProxyDomains => 'Proxy-All Mode Proxy Domains';

  @override
  String get proxyAllModeDirectDomains => 'Proxy-All Mode Direct Domains';

  @override
  String get proxyAllModeDirectIps => 'Proxy-All Mode Direct IPs';

  @override
  String get ruBlockModeProxyDomains => 'RU-Block Mode Proxy Domains';

  @override
  String get ruBlockModeProxyIps => 'RU-Block Mode Proxy IPs';

  @override
  String get ruBlockAllModeProxyDomains => 'RU-Block(All) Mode Proxy Domains';

  @override
  String get ruBlockAllModeProxyIps => 'RU-Block(All) Mode Proxy IPs';

  @override
  String get ipToDomain => 'IP -> Domain';

  @override
  String get proFeatureDescription => 'This is a Pro feature. Upgrade to Pro to unlock all features';

  @override
  String get becomePermanentPro => 'Become Permanent Pro User';

  @override
  String get becomePermanentProDescription => 'Become permanent Pro user';

  @override
  String get tryPro => 'Try Pro';

  @override
  String get newUserProTrial => 'New users can try Pro for 7 days';

  @override
  String get purchase => 'Purchase';

  @override
  String get purchaseCancelled => 'Purchase Cancelled';

  @override
  String get verifyingPurchase => 'Verifying Purchase...';

  @override
  String purchaseVerificationFailed(String reason) {
    return 'Unable to verify purchase: $reason';
  }

  @override
  String ifYouHavePaid(String orderId) {
    return 'If you have paid, don\'t worry, your payment will be automatically refunded by the store. If you have any questions, please contact us. Order ID: $orderId';
  }

  @override
  String get invalidPurchase => 'Invalid Purchase';

  @override
  String get purchaseSuccessful => 'Purchase Successful';

  @override
  String purchaseFailed(String status) {
    return 'Purchase failed: $status';
  }

  @override
  String get unableToConnectToStore => 'Unable to connect to store';

  @override
  String get testflightPurchaseNotSupported => 'TestFlight version does not support purchase.';

  @override
  String get loginBeforePurchase => 'Please login before purchasing. New users can try Pro for 7 days';

  @override
  String get loginBeforeRestore => 'Please login before restoring purchase.';

  @override
  String get alternativePurchase => 'If purchase fails, please try other platforms or official website.';

  @override
  String get upgradeToPermanentPro => 'Upgrade to Pro';

  @override
  String get upgrade => 'Upgrade';

  @override
  String get changePeriod => 'Change Period';

  @override
  String get downgrade => 'Downgrade';

  @override
  String get caseInsensitive => 'Case Insensitive';

  @override
  String get startFailed => 'Failed to start';

  @override
  String startFailedWithReason(String reason) {
    return 'Failed to start: $reason';
  }

  @override
  String get startFailedReasonServiceNotInstalled => 'Service is not installed. Please rerun UmiVPN as an administrator and start again, during which the service will be installed automatically, or change inbound mode.';

  @override
  String get startFailedReasonNoNode => 'No node';

  @override
  String get startFailedReasonNoEnabledNode => 'No enabled nodes, enable at least one node';

  @override
  String get startFailedReasonNoSelected => 'No selected node';

  @override
  String get noServersInDesiredCountry => 'Sorry, no servers of desired country are found. Please change country';

  @override
  String failedToUpdateSub(String value) {
    return 'Failed to update subscription: $value';
  }

  @override
  String get failedToAddSubscription => 'Failed to add subscription, there is an existing subscription with the same link';

  @override
  String get tunNeedAdmin => 'To use tun, rerun UmiVPN as administrator';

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
      other: 'nodes',
      one: 'node',
    );
    String _temp1 = intl.Intl.pluralLogic(
      value2,
      locale: localeName,
      other: 'nodes failed',
      one: 'node failed',
    );
    return 'Successfully got $value1String $_temp0, $value2String $_temp1';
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
      other: 'subscriptions',
      one: 'subscription',
    );
    String _temp1 = intl.Intl.pluralLogic(
      value2,
      locale: localeName,
      other: 'subscriptions',
      one: 'subscription',
    );
    String _temp2 = intl.Intl.pluralLogic(
      value3,
      locale: localeName,
      other: 'nodes',
      one: 'node',
    );
    String _temp3 = intl.Intl.pluralLogic(
      value4,
      locale: localeName,
      other: 'nodes',
      one: 'node',
    );
    return 'Successfully updated $value1String $_temp0, $value2String $_temp1 failed. $value3String $_temp2 added, $value4String $_temp3 failed to parse';
  }

  @override
  String get failedToUpdateCountry => 'Failed to update areas';

  @override
  String get keepAlivePeriodMustBeBetween2And60 => 'Need to be between 2 and 60';

  @override
  String get showApp => 'Show App';

  @override
  String get hideApp => 'Hide App';

  @override
  String get showSystemApps => 'Show System Apps';

  @override
  String get hideSystemApps => 'Hide System Apps';

  @override
  String get doubleTapToDelete => 'Double tap to delete';

  @override
  String get method => 'Method';

  @override
  String get sshKeyPath => 'SSH Key File Path';

  @override
  String get useCommonSshKey => 'Use Added SSH Key';

  @override
  String get addCommonSshKey => 'Add SSH Key';

  @override
  String get sshKeyContentOrPathRequired => 'At least one of SSH Key Content or SSH Key File Path is required';

  @override
  String get failedToAddCommonSshKey => 'Failed to add SSH key';

  @override
  String get failedToAddCommonSshKeyDueToDuplicateName => 'Failed to add SSH key because there is a key with the same name';

  @override
  String get quickDeploy => 'Quick Deploy';

  @override
  String get deploy => 'Deploy';

  @override
  String get close => 'Close';

  @override
  String deploySuccess(String deploy, String server) {
    return '$deploy on Server-$server succeeded';
  }

  @override
  String failedToDeploy(String value) {
    return 'Failed to deploy: $value';
  }

  @override
  String get peerCertChainSHA256Hash => 'SHA256';

  @override
  String get serverCA => 'Root CA';

  @override
  String failedToInitGrpcClient(String value) {
    return 'Failed to init grpc client: $value';
  }

  @override
  String get block => 'Block';

  @override
  String get failure => 'Failure';

  @override
  String get appKeyword => 'App Keyword';

  @override
  String get sniffDomain => 'Sniff Domain';

  @override
  String get trafficStats => 'Traffic Stats';

  @override
  String get useSshKey => 'Use SSH Key';

  @override
  String get errorOnly => 'Error Only';

  @override
  String get all => 'All';

  @override
  String get failedToUndoBlockDns => 'Failed to remove the WFP filter for blocking dns traffic of primary NIC, please close this app which can remove the filter';

  @override
  String get failedToRemoveSystemProxy => 'Failed to remove system proxy, please remove it mannually at Settings > Internet Settings > Proxy. If you do not know how, please contact us.';

  @override
  String get installingWindowsService => 'Installing service...';

  @override
  String get windowsServiceInstalled => 'Service installed!';

  @override
  String get removeWindowsService => 'Remove Windows service';

  @override
  String get removeWindowsServiceConfirmTitle => 'Remove Windows service?';

  @override
  String get removeWindowsServiceConfirmMessage => 'This uninstalls the UmiVPN background service. Run the app as administrator if removal fails. TUN mode can reinstall the service when you connect again.';

  @override
  String get removeWindowsServiceConfirm => 'Remove';

  @override
  String get removeWindowsServiceRequiresAdmin => 'Removing the service requires running UmiVPN as administrator.';

  @override
  String get windowsServiceRemoved => 'Windows service removed.';

  @override
  String failedToChangeNode(String value) {
    return 'Failed to change node: $value';
  }

  @override
  String get failureDetail => 'Failure detail';

  @override
  String get failedNodes => 'Failed nodes';

  @override
  String get failedSub => 'Failed subscriptions';

  @override
  String get addRemark => 'Add a remark?';

  @override
  String get multiSelect => 'Multi Select';

  @override
  String get share => 'Share';

  @override
  String get quickAction => 'Quick Action';

  @override
  String get deleteUnusable => 'Delete Unusable Nodes';

  @override
  String get smallScreenPreference => 'Small Screen Preference';

  @override
  String get chainProxy => 'Chain Proxy';

  @override
  String get singleNode => 'Single Node';

  @override
  String get multipleNodes => 'Multiple Nodes';

  @override
  String get balanceStrategy => 'Balance Strategy';

  @override
  String get manualNodeMode => 'Manual Mode';

  @override
  String get outboundMode => 'Outbound';

  @override
  String get random => 'Random';

  @override
  String get mode => 'Mode';

  @override
  String get balanceStrategyMemory => 'Memory';

  @override
  String get selectingStrategy => 'Select Strategy';

  @override
  String get mostThroughput => 'Speed Highest';

  @override
  String get allOk => 'Usable';

  @override
  String get yourDevices => 'Your Devices';

  @override
  String get destination => 'Destination';

  @override
  String get addNewNode => 'Add New Node';

  @override
  String get useExistingNode => 'Use Existing Node';

  @override
  String get atLeastTwoNodes => 'At least two nodes are required';

  @override
  String get advancedMode => 'Pro Mode';

  @override
  String get simpleMode => 'Simple Mode';

  @override
  String get rule => 'Rule';

  @override
  String get set => 'Set';

  @override
  String get selector => 'Selector';

  @override
  String get atmoicDomainSet => 'Small Domain Set';

  @override
  String get greatDomainSet => 'Large Domain Set';

  @override
  String get atmoicIpSet => 'Small IP Set';

  @override
  String get greatIpSet => 'Large IP Set';

  @override
  String get createGreatDomainSet => 'Create Great Domain Set';

  @override
  String get editGreatDomainSet => 'Edit Great Domain Set';

  @override
  String get createSmallDomainSet => 'Create Small Domain Set';

  @override
  String get editSmallDomainSet => 'Edit Small Domain Set';

  @override
  String get editGreatIpSet => 'Edit Great IP Set';

  @override
  String get createGreatIpSet => 'Create Great IP Set';

  @override
  String get editAppSet => 'Edit App Set';

  @override
  String get condition => 'Condition';

  @override
  String get range => 'Range';

  @override
  String get account => 'Account';

  @override
  String get logout => 'Logout';

  @override
  String get geoSiteOrGeoIPFileNotFound => 'Downloading needed geo files...';

  @override
  String get createIpSmallSet => 'Create IP Small Set';

  @override
  String get editIpSmallSet => 'Edit IP Small Set';

  @override
  String get deleteFailed => 'Delete failed';

  @override
  String get deleteAccount => 'Delete Account';

  @override
  String get deleteAccountConfirm => 'Are you sure you want to delete your account? This action cannot be undone. If you register again with this email, the new account will not be able to use the free plan.';

  @override
  String get deleteAccountConfirmWord => 'delete';

  @override
  String deleteAccountTypeConfirm(String word) {
    return 'Type $word to confirm';
  }

  @override
  String get setPassword => 'Set Password';

  @override
  String get setPasswordDesc => 'Set a password to sign in on other devices using your email and password.';

  @override
  String get newPassword => 'New Password';

  @override
  String get confirmPassword => 'Confirm Password';

  @override
  String get passwordTooShort => 'Password must be at least 6 characters';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get passwordUpdated => 'Password updated successfully';

  @override
  String get domainSetDescription => 'The following domain set uses proxy DNS server (default 8.8.8.8 and 1.1.1.1) to resolve, other domains use direct DNS server (default is dns servers of your primary physical nic, or 223.5.5.5 and 114.114.114.114 if the former cannot be known) to resolve';

  @override
  String get routerRuleDescription => 'For each connection, rules are matched one by one from top to bottom, if a rule matches, the following rules will not be considered. If no rule matches, the connection will abort.';

  @override
  String get dstIpSet => 'Destination IP Set';

  @override
  String get ruleNameUmiVPNTestNodes => 'UmiVPN Node Testing';

  @override
  String get ruleNameInternalDnsProxyGoProxy => 'Internal DNS (CF)';

  @override
  String get ruleNameInternalDnsDirectGoDirect => 'Internal DNS (Aliyun & CF)';

  @override
  String get ruleNameProxyDnsServerGoProxy => 'Default Proxy DNS Server';

  @override
  String get ruleNameDirectDnsServerGoDirect => 'Default Direct DNS Server';

  @override
  String get ruleNameDnsHijack => 'DNS Hijack: Non-Direct Domain';

  @override
  String get ruleNameCustomDirectDomain => 'Custom Direct Domain';

  @override
  String get ruleNameCustomDirectIp => 'Custom Direct IP';

  @override
  String get ruleNameCustomProxyDomain => 'Custom Proxy Domain';

  @override
  String get ruleNameCustomProxyIp => 'Custom Proxy IP';

  @override
  String get ruleNameProxyApp => 'Proxy App';

  @override
  String get ruleNameDirectApp => 'Direct App';

  @override
  String get ruleNameCnDirectIp => 'CN Mode Direct IPs';

  @override
  String get ruleNameDefaultProxy => 'Default Proxy';

  @override
  String get ruleNameCnDirectDomain => 'CN Mode Direct Domains';

  @override
  String get ruleNameGfwProxyDomain => 'GFW Mode Proxy Domains';

  @override
  String get ruleNameGfwProxyIp => 'GFW Mode Proxy IPs';

  @override
  String get ruleNameRuBlockProxyDomain => 'RU-Block Mode Proxy Domains';

  @override
  String get ruleNameRuBlockProxyIp => 'RU-Block Mode Proxy IPs';

  @override
  String get ruleNameRuBlockAllProxyDomain => 'RU-Block(All) Mode Proxy Domains';

  @override
  String get ruleNameRuBlockAllProxyIp => 'RU-Block(All) Mode Proxy IPs';

  @override
  String get ruleNameDefaultDirect => 'Default Direct';

  @override
  String get ruleNameGlobalDirectDomain => 'Proxy-All Mode Direct Domains';

  @override
  String get ruleNameGlobalDirectIp => 'Proxy-All Mode Direct IPs';

  @override
  String get addAppSet => 'Add App Set';

  @override
  String get pro => 'Lifetime Pro Account';

  @override
  String get proxyShare => 'Proxy Share';

  @override
  String get sniff => 'Sniff';

  @override
  String get proxyShareDesc => 'Enable HTTP and SOCKS inbound after VPN starts, so that other devices in the local network can access the internet through this machine. The inbound name is \"proxyShare\", which you can use in rules.';

  @override
  String get loginSuccess => 'Login Success';

  @override
  String get emailLogin => 'Login by Email';

  @override
  String get google => 'Google';

  @override
  String get apple => 'Apple';

  @override
  String get microsoft => 'Microsoft';

  @override
  String get rateApp => 'Rate UmiVPN';

  @override
  String get rateAppPromptDesc => 'Enjoying UmiVPN? Review UmiVPN on the Microsoft Store! Thanks';

  @override
  String get notNow => 'Not now';

  @override
  String get userConsend => 'Once you login, your email will be stored in our server until you delete your account. This is neccessary for providing account login. We do not share your email with any third party. Do you allow us to store your email?';

  @override
  String get okay => 'Okay';

  @override
  String get disagree => 'Disagree';

  @override
  String get reject => 'Reject';

  @override
  String get greatSetDescription1 => 'A large set is composed of small sets or other large sets. When telling whether a domain/IP is in the set, the exluded sets will be considered first, if the domain is in any of the excluded set, then the domain is not in the set. ';

  @override
  String get greatSetDescription2 => 'A large set can have a mutually exclusive set. If a domain/IP is in set A, then the domain/IP is not in it\'s mutually exclusive set.';

  @override
  String get pleaseLoginFirst => 'Please login first';

  @override
  String get telegram => 'Telegram';

  @override
  String failedToDownloadGeoData(String value) {
    return 'Failed to download GeoData: $value';
  }

  @override
  String get doNotUse1080IOS => 'Do not use 1080 on iOS';

  @override
  String get deletedNode => 'Deleted Node';

  @override
  String selectorContainsDeletedLandHandler(String value) {
    return 'Selector $value uses a deleted node as landing node, please remove it and retry';
  }

  @override
  String get tunIpv6Settings => 'TUN IP Settings';

  @override
  String get alwaysEnableIpv6 => 'Always Enable IPv6';

  @override
  String get dependsOnDefaultNic => 'Depends on Default Physical NIC';

  @override
  String get dependsOnDefaultNicDesc => 'If the default physical NIC supports IPv6, then the TUN NIC will also support IPv6, otherwise IPv6 is not supported';

  @override
  String get tunRejectIpv6 => 'Fast IPv6 Fallback';

  @override
  String get tunRejectIpv6Desc => 'Pick a node based on source apps and destination IP, when the picked node does not support IPv6, reject IPv6 connections immediately so apps fall back to IPv4 quickly';

  @override
  String get ipv6UseDomain => 'Connect IPv6 by Domain';

  @override
  String get ipv6UseDomainDesc => 'When the selected node does not support IPv6, connect to IPv6 destinations using their sniffed domain name instead of the IPv6 address';

  @override
  String get emptyAaaaWithoutIpv6 => 'Empty IPv6 DNS Answers';

  @override
  String get emptyAaaaWithoutIpv6Desc => 'For an AAAA query, pick a node based on domain, if the picked node does not support IPv6, answer the AAAA DNS query with an empty result so apps use IPv4 right away';

  @override
  String failedToCreateAllFirstLaunch(String value) {
    return 'Failed to create database tables: $value';
  }

  @override
  String failedToInsertDefaultData(String value) {
    return 'Failed to insert default data into database: $value';
  }

  @override
  String newVersionDownloadedDialog(String version) {
    return 'New version $version downloaded, install it?';
  }

  @override
  String get skipThisVersion => 'Skip this version';

  @override
  String get install => 'Install';

  @override
  String get later => 'Remind Me Later';

  @override
  String get autoUpdateDescription => 'Automatically downloading new version and notify you when it\'s ready';

  @override
  String downloading(String version) {
    return 'Downloading $version...';
  }

  @override
  String installFailed(String reason) {
    return 'Failed to install update, reason: $reason';
  }

  @override
  String get tun46SettingIpv4Only => 'IPv4 Only';

  @override
  String get tun46SettingIpv4AndIpv6 => 'IPv4 and IPv6';

  @override
  String get ad => 'Ads';

  @override
  String get advancedSettingDesc => 'VPN related settings';

  @override
  String get fakeDnsDesc => 'FakeDNS can reduce latency';

  @override
  String get fakeDnsAllDomains => 'FakeDNS for All Domains';

  @override
  String get fakeDnsAllDomainsDesc => 'Use FakeDNS for all domains, not only the ones that go through proxy. Reconnects the VPN';

  @override
  String get hijackAllDns => 'Hijack All DNS Queries';

  @override
  String get hijackAllDnsDesc => 'Handle all DNS queries, not only the ones sent to the default DNS servers of the network interface. Reconnects the VPN';

  @override
  String get failedToChangeDnsHijack => 'Failed to change DNS hijack setting';

  @override
  String get directFallback => 'Direct Connection Fallback';

  @override
  String get directFallbackDesc => 'When a direct connection to an IP has not connected after 3 seconds, also connect to its domain and use whichever connects first. Reconnects the VPN';

  @override
  String get failedToChangeDirectFallback => 'Failed to change direct connection fallback setting';

  @override
  String get proxyPorts => 'Local Proxy Ports';

  @override
  String get proxyPortRandom => 'Random';

  @override
  String get proxyPortFixed => 'Fixed';

  @override
  String get proxyPortRandomDesc => 'Ports of the local HTTP and SOCKS proxies in system proxy mode. Uses 10800 (HTTP) and 10801 (SOCKS); if a port is in use, a random free port is used instead';

  @override
  String get proxyPortFixedDesc => 'Ports of the local HTTP and SOCKS proxies in system proxy mode. Always uses the ports above; if a port is in use, the VPN may fail to connect. Reconnects the VPN';

  @override
  String get proxyPortsMustDiffer => 'HTTP and SOCKS ports must be different';

  @override
  String get reset => 'Reset';

  @override
  String get balanceMode => 'Balance Mode';

  @override
  String get balanceModeDesc => 'Use multiple servers at the same time';

  @override
  String get general => 'General';

  @override
  String get light => 'Light';

  @override
  String get dark => 'Dark';

  @override
  String get system => 'System';

  @override
  String get themeMode => 'Theme';

  @override
  String get serverError => 'Server Error';

  @override
  String get gfwDesc => 'All domains/IPs of GFW go proxy, others go direct';

  @override
  String get cnDesc => 'All domains/IPs of China mainland go direct, others go proxy';

  @override
  String get proxyAllDesc => 'All non-private domains/IPs go proxy';

  @override
  String get whitelist => 'Whitelist';

  @override
  String get whitelistDesc => 'Only selected apps go through UmiVPN; other apps bypass the VPN';

  @override
  String get whitelistAppsHint => 'Select the apps that should go through UmiVPN';

  @override
  String get whitelistEmptyMessage => 'Please select the apps that should go through UmiVPN';

  @override
  String get whitelistRequiresTun => 'Whitelist mode requires TUN';

  @override
  String get dnsRule => 'DNS Rules';

  @override
  String get dnsRuleNameGfwProxyFake => 'GFW Mode Proxy Domains(A/AAAA)';

  @override
  String get dnsRuleNameGfwProxy => 'GFW Mode Proxy Domains';

  @override
  String get dnsRuleNameRuBlockProxyFake => 'RU-Block Mode Proxy Domains(A/AAAA)';

  @override
  String get dnsRuleNameRuBlockProxy => 'RU-Block Mode Proxy Domains';

  @override
  String get dnsRuleNameRuBlockAllProxyFake => 'RU-Block(All) Mode Proxy Domains(A/AAAA)';

  @override
  String get dnsRuleNameRuBlockAllProxy => 'RU-Block(All) Mode Proxy Domains';

  @override
  String get dnsRuleNameCnProxyFake => 'CN Mode Proxy Domains(A/AAAA)';

  @override
  String get dnsRuleNameCnProxy => 'CN Mode Proxy Domains';

  @override
  String get dnsRuleNameProxyAllProxyFake => 'Proxy-All Mode Proxy Domains(A/AAAA)';

  @override
  String get dnsRuleNameProxyAllProxy => 'Proxy-All Mode Proxy Domains';

  @override
  String get dnsRuleNameDefaultDirect => 'Others';

  @override
  String get routerRules => 'Router Rules';

  @override
  String get dnsRuleDesc => 'For each DNS request, rules are matched one by one starting from the top. If a rule matches, the following rule will not be considered. The dns server specified by the rule will be used to handle the dns query';

  @override
  String get dnsServer => 'DNS Server';

  @override
  String get howDnsRuleMatch => 'When all conditions match or there is no condition enabled, a dns rule matches.';

  @override
  String get selectAtleastOneDnsServer => 'Select at least one dns server';

  @override
  String get dnsType => 'DNS Type';

  @override
  String get directDnsServer => 'Direct DNS Server';

  @override
  String get proxyDnsServer => 'Proxy DNS Server';

  @override
  String get addDnsServer => 'Add DNS Server';

  @override
  String get useDefaultDnsServer => 'Use DNS servers of default NIC. If unable to get the servers, fallback to use the above servers.';

  @override
  String get useDefaultNicDnsServer => 'Use DNS servers of default NIC. If unable to get the servers, use the following:';

  @override
  String get addDnsAddressHint => 'Multiple addresses supported. Use comma to seperate. Each dns query will be sent to all addresses simultaneouly, the first reply will be used.';

  @override
  String get invalidUrl => 'Invalid URL';

  @override
  String get duplicateDnsServerName => 'Duplicate DNS server name';

  @override
  String get dnsTypeConditionDesc => 'If checked, then this condition is enabled. The condition is true only when the type of a dns query is in the selected type.';

  @override
  String enabledConditions(num number) {
    final intl.NumberFormat numberNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
      
    );
    final String numberString = numberNumberFormat.format(number);

    return 'Enabled conditions: $numberString';
  }

  @override
  String get showSelector => 'Show Selector';

  @override
  String get hideSelector => 'Hide Selector';

  @override
  String get showHandler => 'Show Handler';

  @override
  String get hideHandler => 'Hide Selector';

  @override
  String get restoreIAP => 'Restore Purchase';

  @override
  String get debugLog => 'Debug Log';

  @override
  String get upload => 'Upload';

  @override
  String get saveToDownloadFolder => 'Save to Download';

  @override
  String get saveToDownloadFolderDesc => 'Move the logs to your Download folder';

  @override
  String get debugLogDesc => 'If you encountered any problem during using UmiVPN, you can enable the button, and wait until the problem occur again, then click upload to upload the logs to us, rememeber to close it and delete the logsafter uploading.  Developer logs are not uploaded automatically since they contain your network activities, including the websites and apps you use. We delete the logs immediately once we process them.';

  @override
  String get clashFormatSupported => 'Only Clash Rule files are supported';

  @override
  String get network => 'Network';

  @override
  String get source => 'Source';

  @override
  String get fallbackToProxy => 'Fallback To Proxy';

  @override
  String get fallbackToProxySetting => 'When a direct connection failed, fallback to use proxy. The node selected by the \"Proxy\" selector will be used, if the selector does not exist, a random nodes will be selected';

  @override
  String get installAsWinService => 'Add UmiVPN to Windows Service';

  @override
  String get installAsWinServiceDesc => 'Before use TUN, UmiVPN needs to be added into Windows Service. Click Yes to install UmiVPN as a service, which would require you to give permission in the following UAC prompt window.';

  @override
  String get placeOnTop => 'Top';

  @override
  String get stopPlaceOnTop => 'Untop';

  @override
  String fallbackTo(String node) {
    return 'Fallback to $node';
  }

  @override
  String get pingTestMethod => 'Latency Test Method';

  @override
  String get pingReal => 'Real Latency';

  @override
  String get pingRealDesc => 'Time used to retrieve a result';

  @override
  String get pingRtt => 'RTT';

  @override
  String get pingRttDesc => 'Round-trip time to the server';

  @override
  String get startOnBoot => 'Start on Boot';

  @override
  String get startOnBootDesc => 'Start UmiVPN automatically at startup';

  @override
  String get alwaysOn => 'Always ON';

  @override
  String get alwaysOnDesc => 'As long as you did not click disconnect, always try to be connected when the app is running';

  @override
  String get checkAndUpdate => 'Check and Update';

  @override
  String get noNewVersion => 'No new versions';

  @override
  String get enableSystemExtension => 'Please enable UmiVPN SystemExtension by going to System Settings -> General -> Login Items & Extensions -> Network Extensions';

  @override
  String get systemProxyPortSetting => 'System Proxy Port Setting';

  @override
  String get randomPorts => 'Random Ports';

  @override
  String get staticPorts => 'Static Ports';

  @override
  String get whenNoDomain => 'Sniff When No Domain Info';

  @override
  String get enable => 'Enable';

  @override
  String get disable => 'Disable';

  @override
  String get checkUpdate => 'Check Update';

  @override
  String get handlerCopiedSuccess => 'Copy succeeded. The node has been added to the Default group';

  @override
  String get hysteriaRejectQuic => 'Reject QUIC';

  @override
  String get syncBackup => 'Sync & Backup';

  @override
  String get cloudSync => 'Cloud Sync';

  @override
  String get cloudSyncDesc1 => 'Sync your database between multiple devices. ';

  @override
  String get cloudSyncDesc2 => 'For Android devices with Google Services installed and Apple devices that can communicate with Google FCM servers, sync are real-time. Otherwise, sync will happen every 5 minutes.';

  @override
  String get cloudSyncDesc3 => 'The sync data will be automatically cleared from the cloud after your device have fetched them. If your device has not fetched them for 7 days, the data will deleted from the cloud.';

  @override
  String get nodeSub => 'Node/Subscription';

  @override
  String get routeSetDNSSelector => 'Rule/Set/Selector/DNS';

  @override
  String get selectorSetting => 'Selector Settings';

  @override
  String get serverKey => 'Server/Key';

  @override
  String get lanSync => 'LAN Sync';

  @override
  String get sync => 'Sync';

  @override
  String get conditaionWarn1 => 'In most cases, domain conditions and IP conditions should not exist at the same time. When they both exist, the rule will only match when the request has both domain and IP information, which is not always the case.';

  @override
  String get setName => 'Set Name';

  @override
  String get addSet => 'Add Set';

  @override
  String get domainIpAppConditionDesc => 'When a request\'s domain/IP/App is in any of the sets, the rule matches.';

  @override
  String get backup => 'Database Backup';

  @override
  String get autoBackup => 'Auto Backup';

  @override
  String get autoBackupDesc => 'Automatically backup database to cloud once a day.';

  @override
  String get currentBackup => 'Current Backup';

  @override
  String get uploadDb => 'Upload';

  @override
  String get restoreDb => 'Restore';

  @override
  String get deleteCloudDb => 'Delete database in cloud';

  @override
  String get uploadDbSuccess => 'Upload database successfully';

  @override
  String get restoreDbSuccess => 'Restore database successfully';

  @override
  String get deleteDbSuccess => 'Delete successfully';

  @override
  String get gridView => 'Grid View';

  @override
  String get listView => 'List View';

  @override
  String get sort => 'Sort';

  @override
  String get clear => 'Clear';

  @override
  String get fallbackRetryDomain => 'Retry Domain';

  @override
  String get fallbackRetryDomainDesc => 'If a proxy connection uses ip targets and failed due to i/o timeout(this might due to DNS pollution), use domain as target and retry. The sniffed domain of the connection will be used first, if it is unavailable, the ip-to-domain domain will be used.';

  @override
  String get backupPasswordDesc => 'Used to encrypt database. Only devices with this password can restore backups. The password is encrypted and stored locally.';

  @override
  String get syncPasswordDesc => 'Used to encrypt sync data. Only devices with this password can sync data successfully. The password is encrypted and stored locally.';

  @override
  String get addDomainIpAppSet => 'Add Domain/App/IP Set';

  @override
  String get unsaved => 'Unsaved';

  @override
  String get rememberPasswordInMemory => 'Remember sudo password in memory for later use';

  @override
  String get doNotShowAgain => 'Do not show again';

  @override
  String get rpmTunNotice => 'When TUN is on, Reverse Path Forwarding mode will be set to Loose(2) and reset to what it was when disconnect. You can go to the following website to learn about Reverse Path Forwarding';

  @override
  String get internalDnsDesc => 'Internal DNS servers are used to resolve domains when outbounds are dialing. There are two of them, one is internal-dns-proxy, which uses the Proxy selector to connect to 1.1.1.1; the other is internal-dns-direct, which uses directly connect to 223.5.5.5 and 1.1.1.1. The internal-dns-direct is used first, if it failed, the internal-dns-proxy will be used.';

  @override
  String get nodeSetDesc => 'There is a small domain set named \"__node__\" which contains domains and SNIs of all nodes. There is also a small IP set named \"__node__\" which contains IPs of all nodes.';

  @override
  String get dnsNameDesc => 'A DNS server\'s name can be referenced in the inbound condition to specify which node it uses.';

  @override
  String get directAppSetDesc => 'On Android, applications in the direct app set will not go through UmiVPN (Split Tunnel)';

  @override
  String get deleteDebugLogs => 'Delete Debug Logs';

  @override
  String get conditionDesc => 'When a connection does not have IP info, IP condition will be false and the rule will not match. Similarly, when a connection does not have domain info, domain condition will be false and the rule will not match.';

  @override
  String get lookupEch => 'Lookup ECH';

  @override
  String get lookupEchDesc => 'If enabled and above ECH Config is empty, ECH config will be looked up from DNS server. If lookup success, use ECH, otherwise do not use ECH.';

  @override
  String get adWanted => 'Publish Ads';

  @override
  String get basicQuickDeployTitle => 'Two cores, four protocols';

  @override
  String get basicQuickDeploySummary => 'Deploy Xray, Hysteria cores and set nodes with four common protocols';

  @override
  String get basicQuickDeployDetails => 'Install Xray-core and Hysteria, and deploy the following four inbound. If the server has already installed Xray or Hysteria, the original configuration will be replaced. If the server has not enabled BBR, BBR will be enabled.';

  @override
  String get basicQuickDeployContent1 => 'Vmess five random ports';

  @override
  String get basicQuickDeployContent2 => 'Shadowsocks five random ports';

  @override
  String get basicQuickDeployContent3 => 'Hysteria 443 port';

  @override
  String get basicQuickDeployContent4 => 'Vless-XTLS-Vision 443 port';

  @override
  String get masqueradeQuickDeployTitle => 'Reality/XHTTP';

  @override
  String get masqueradeQuickDeploySummary => 'Install Xray-core and deploy Reality/XHTTP inbound. If the server has already installed Xray, the original configuration will be replaced. If the server has not enabled BBR, BBR will be enabled.';

  @override
  String get masqueradeQuickDeployDetails => 'Install Xray-core, and deploy Reality/XHTTP inbound. If the server has already installed Xray, the original configuration will be replaced. If the server has not enabled BBR, BBR will be enabled.';

  @override
  String fatalError(String error) {
    return 'An error occurred. Please restart UmiVPN. Error: $error';
  }

  @override
  String get exit => 'Exit';

  @override
  String get info => 'Info';

  @override
  String get selectAtleastOneSelector => 'Select at least one selector';

  @override
  String get addRouteMode => 'Add Route Mode';

  @override
  String get setNameProxyApp => 'Proxy';

  @override
  String get setNameDirectApp => 'Direct';

  @override
  String get defaultSelectorTag => 'Proxy';

  @override
  String get selectAtleastOneNode => 'Select at least one node';

  @override
  String insertDefaultError(String error) {
    return 'Failed to insert default data, please restart UmiVPN and add them in the routing page. Reason: $error';
  }

  @override
  String get pleaseSelectARoutingMode => 'Please select a routing mode';

  @override
  String get addRouteModeNotice => 'Clicking the + button to add a routing mode.';

  @override
  String get freeUserCannotUseCustomRoutingMode => 'Free users cannot use custom routing modes. Please select a default routing mode. You can add default routing modes in the routing page.';

  @override
  String get defaultRouteModes => 'Default modes';

  @override
  String get custom => 'Custom';

  @override
  String get geositeUrlDesc => 'If empty, the geosite.dat provided by LoyalSoldier will be used';

  @override
  String get geoUrlDesc => 'If empty, the geoip.dat provided by LoyalSoldier will be used';

  @override
  String get ruBlocked => 'Russia Blocked';

  @override
  String get ruBlockedDesc => 'Domains/IPs blocked in Russia go proxy, others go direct';

  @override
  String get ruBlockedAll => 'Russia Blocked(All)';

  @override
  String get ruBlockedAllDesc => 'All domains/IPs known to be blocked in Russia go proxy, others go direct';

  @override
  String get dnsServerProxy => 'Proxy DNS Server';

  @override
  String get dnsServerDirect => 'Direct DNS Server';

  @override
  String get sniffDomainForIpConnection => 'If a connection use IP target, sniff domain';

  @override
  String get resolveDomain => 'For connections using domain targets, use DNS to resolve IPs. When each resolved IP make the IP condition true, the condition is true';

  @override
  String get skipSniff => 'No Sniff';

  @override
  String get resolve => 'Resovle';

  @override
  String get skipResolve => 'No Resolve';

  @override
  String get describeTheProblem => 'Please describe the problem you encountered, if you have already contacted customer service, you can leave it blank';

  @override
  String get debugLogNotAvailable => 'Developer log function is not available in non-store version';

  @override
  String get useBloomFilter => 'Use Bloom Filter in iOS';

  @override
  String get useBloomFilterDesc => 'Bloom Filter can reduce memory usage, however, there is a small chance (1%) of false positives: domains not in the set might be misclassified as in the set.';

  @override
  String get addFromClashRuleFiles => 'Add from Clash Rule Files';

  @override
  String get selectFromInstalledApps => 'Select from Installed Apps';

  @override
  String get ipToDomainDesc => 'IP -> Domain is got from the recent DNS history. Because many domains can be resolved to the same IP, it might not be the actual domain. Therefore, the connection is likely to have the domain, but not guaranteed.';

  @override
  String get followingAiTranslated => 'The following languages are translated by AI, which may not be accurate.';

  @override
  String get addToDefault => 'Add to Default';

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
  String get couldNotOpenAppStoreSubscriptions => 'Could not open subscription management. Please go to Settings > [Your Name] > Subscriptions to manage your subscription.';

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
  String get currentLocationUnavailable => 'Current location is unavailable. Please select another.';

  @override
  String get jumpToSelected => 'Jump to selected';

  @override
  String get selectLocation => 'Select location';

  @override
  String get showRealtimeLogs => 'Show realtime logs';

  @override
  String get byArea => 'By area';

  @override
  String get byServer => 'By server';

  @override
  String get byHandler => 'By handler';

  @override
  String handlerCount(int count) {
    return '$count handlers';
  }

  @override
  String get noHandlersMessage => 'Sorry, no handler matching your choice is available now. Please change location or try again later.';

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

    return '$countString days';
  }

  @override
  String get areYouSureReactivate => 'Are you sure you want to reactivate?';

  @override
  String get areYouSureCancel => 'Are you sure you want to cancel?';

  @override
  String get subscriptionCancelDialogBody => 'After cancellation, you will continue to have access until the end of your current billing period.';

  @override
  String get subscriptionCancelDialogStripeReactivationInfo => 'You can reactivate your subscription at any time.';

  @override
  String get failedToReactivateSubscription => 'Failed to reactivate subscription';

  @override
  String get failedToCancelSubscription => 'Failed to cancel subscription';

  @override
  String get cancelled => 'Cancelled';

  @override
  String get dataRefresh => 'Refresh';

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
  String get subscriptionBillingNotice => 'UnionPay (China Union) cards may be declined. This is a subscription—you are billed each billing cycle. You can cancel anytime.';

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
    return 'When renew, plan will change to $plan ($period)';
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
  String get welcomeToUmiVPN => 'Welcome to UmiVPN!';

  @override
  String get gotIt => 'Got It';

  @override
  String get enableAppOpenAds => 'App Open Ads';

  @override
  String get enableAppOpenAdsDesc => 'Once enabled, the connection duration will be 30 minutes instead of 15 minutes. An ad will appear when you open UmiVPN.';

  @override
  String get showHomeAds => 'Home Page Ads';

  @override
  String get showHomeAdsDesc => 'Show promotional ads on the home page. Turn this off if you prefer not to see them.';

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
  String get directAppTipTitle => 'Direct App Set';

  @override
  String get directAppTipDesc => 'For better performance and battery life, we recommend adding apps that don\'t need VPN protection to the Direct app set.';

  @override
  String get viewDirectAppTutorial => 'View tutorial';

  @override
  String get tutorial => 'Tutorial';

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
  String get supportReplied => 'Support replied';

  @override
  String get openSupportChat => 'Open';

  @override
  String get deleteLocalChat => 'Delete chat';

  @override
  String get deleteLocalChatConfirmTitle => 'Delete local chat?';

  @override
  String get deleteLocalChatConfirmMessage => 'This removes cached messages from this device. Server history is not deleted(server history is usually deleted within 7 days automatically). New replies will still appear.';

  @override
  String supportWelcomeMessage(String faqUrl) {
    return 'Welcome! You can ask anything, report any issue, such as unable to access some websites. Thanks for your feedback! (Normally, we respond within 24 hours.). You can also visit our website to see FAQ: $faqUrl';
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
  String get announcements => 'Notifications';

  @override
  String get noAnnouncements => 'No announcements yet';

  @override
  String get failedToLoadAnnouncements => 'Failed to load announcements';

  @override
  String get learnMore => 'Learn more';

  @override
  String get bindToDefaultNic => 'Bind to default network';

  @override
  String get bindToDefaultNicDesc => 'Bind node tests and API traffic to the default network interface. Turn this off if node tests fail on your device. Restart the app after changing.';

  @override
  String get addRule => 'Add Rule';

  @override
  String get ruleNameLabel => 'Name (optional)';

  @override
  String get routeTo => 'Route to';

  @override
  String get matchBy => 'Match by';

  @override
  String get ruleEntriesRequired => 'Add at least one entry.';

  @override
  String get noRoutingRules => 'No rules yet. Add one, or add a domain, IP or app from the log.';

  @override
  String get ruleDomains => 'Domains';

  @override
  String get ruleIps => 'IPs';

  @override
  String get ruleApps => 'Apps';

  @override
  String get whitelistRulesHint => 'Only these apps use UmiVPN, and routing rules apply to their traffic. Changes reconnect the VPN.';

  @override
  String get whitelistVpnApps => 'Apps that use the VPN';

  @override
  String get chooseNode => 'Choose a node';

  @override
  String get ruleNodeUnavailable => 'This node is no longer in the server list. Matching connections fail until you choose another node.';

  @override
  String get ruleNodeRequiresPlan => 'Routing to a specific node requires a paid plan.';

  @override
  String get noRuleNodes => 'No nodes are available right now. Try again later.';

  @override
  String get bypassVpnApps => 'Apps that bypass the VPN';

  @override
  String get bypassVpnAppsDesc => 'These apps don\'t use UmiVPN at all, so routing rules don\'t apply to them. Changes reconnect the VPN.';

  @override
  String bypassVpnAppsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count apps',
      one: '1 app',
      zero: 'None',
    );
    return '$_temp0';
  }

  @override
  String get deleteRuleConfirm => 'Delete this rule?';

  @override
  String get noBypassVpnApps => 'No apps yet.';

  @override
  String get manageDevices => 'Manage Devices';

  @override
  String get devices => 'Devices';

  @override
  String get devicesDesc => 'Devices currently using your account. Removing a device disconnects it from the VPN servers.';

  @override
  String get thisDevice => 'This device';

  @override
  String get unknownDevice => 'Unknown device';

  @override
  String get noActiveDevices => 'No active devices.';

  @override
  String get removeDevice => 'Remove device';

  @override
  String removeDeviceConfirm(String device) {
    return 'Remove $device? It will be disconnected from the VPN.';
  }

  @override
  String get deviceRemoved => 'Device removed';

  @override
  String get failedToLoadDevices => 'Failed to load devices';
}
