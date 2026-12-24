import 'package:flutter/material.dart';
import 'package:flutter_common/widgets/app_bar.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:provider/provider.dart';
import 'package:tm/common.dart';
import 'package:umivpn/l10n/app_localizations.dart';
import 'package:umivpn/main.dart';
import 'package:umivpn/utils/logger.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// A device with active (non-deleted) rows in private.user_servers,
/// as returned by the user-devices edge function.
class ActiveDevice {
  const ActiveDevice({
    required this.sessionId,
    this.deviceModel,
    this.country,
  });

  factory ActiveDevice.fromJson(Map<String, dynamic> json) => ActiveDevice(
        sessionId: json['session_id'] as String,
        deviceModel: json['device_model'] as String?,
        country: json['country'] as String?,
      );

  final String sessionId;
  final String? deviceModel;
  final String? country;
}

Map<String, String> _headers() => {
      'Authorization':
          'Bearer ${supabase.auth.currentSession?.accessToken ?? ''}',
      'User-Agent': 'UmiVPN/$version',
    };

Future<List<ActiveDevice>> fetchActiveDevices() async {
  final response = await supabase.functions.invoke(
    'user-devices',
    method: HttpMethod.get,
    headers: _headers(),
  );
  final devices = (response.data as Map<String, dynamic>)['devices'] as List;
  return devices
      .map((e) => ActiveDevice.fromJson(e as Map<String, dynamic>))
      .toList();
}

Future<void> removeActiveDevice(String sessionId) async {
  await supabase.functions.invoke(
    'user-devices',
    method: HttpMethod.delete,
    headers: _headers(),
    body: {'session_id': sessionId},
  );
}

/// Opened from the account page's "Manage Devices" button. The device list
/// is fetched only when this page opens.
class ManageDevicesPage extends StatelessWidget {
  const ManageDevicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: adaptiveClosableAppBar(
        context,
        title: AppLocalizations.of(context)!.manageDevices,
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: AccountDevicesSection(),
      ),
    );
  }
}

/// Lists the user's active devices, each removable except the current one.
class AccountDevicesSection extends StatefulWidget {
  const AccountDevicesSection({super.key});

  @override
  State<AccountDevicesSection> createState() => _AccountDevicesSectionState();
}

class _AccountDevicesSectionState extends State<AccountDevicesSection> {
  late Future<List<ActiveDevice>> _devicesFuture;
  String? _currentSessionId;
  final Set<String> _removing = {};

  @override
  void initState() {
    super.initState();
    _load();
    context
        .read<FlutterSecureStorage>()
        .read(key: deviceIdKey)
        .then((id) {
      if (mounted) setState(() => _currentSessionId = id);
    }).catchError((Object e) {
      logger.e('read device id', error: e);
    });
  }

  void _load() {
    _devicesFuture = fetchActiveDevices();
  }

  Future<void> _confirmRemove(ActiveDevice device, String name) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.removeDevice),
        content: Text(l10n.removeDeviceConfirm(name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(dialogContext).colorScheme.error,
              foregroundColor: Theme.of(dialogContext).colorScheme.onError,
            ),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    setState(() => _removing.add(device.sessionId));
    try {
      await removeActiveDevice(device.sessionId);
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.deviceRemoved)));
      setState(_load);
    } catch (e) {
      logger.e('remove device', error: e);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    } finally {
      if (mounted) setState(() => _removing.remove(device.sessionId));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(l10n.devices, style: theme.textTheme.titleMedium),
            ),
            IconButton(
              tooltip: l10n.retry,
              icon: const Icon(Icons.refresh_rounded),
              onPressed: () => setState(_load),
            ),
          ],
        ),
        Text(
          l10n.devicesDesc,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 8),
        FutureBuilder<List<ActiveDevice>>(
          future: _devicesFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Padding(
                padding: EdgeInsets.all(16),
                child: Center(child: CircularProgressIndicator()),
              );
            }
            if (snapshot.hasError) {
              logger.e('fetch devices', error: snapshot.error);
              return Row(
                children: [
                  Expanded(child: Text(l10n.failedToLoadDevices)),
                  TextButton(
                    onPressed: () => setState(_load),
                    child: Text(l10n.retry),
                  ),
                ],
              );
            }
            final devices = snapshot.data!;
            if (devices.isEmpty) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(l10n.noActiveDevices),
              );
            }
            return Card(
              margin: EdgeInsets.zero,
              child: Column(
                children: [
                  for (var i = 0; i < devices.length; i++) ...[
                    if (i > 0) const Divider(height: 1),
                    _buildTile(devices[i], l10n),
                  ],
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildTile(ActiveDevice device, AppLocalizations l10n) {
    final theme = Theme.of(context);
    final name = (device.deviceModel?.isNotEmpty ?? false)
        ? device.deviceModel!
        : l10n.unknownDevice;
    final isCurrent = device.sessionId == _currentSessionId;
    final country = device.country;
    return ListTile(
      leading: const Icon(Icons.devices_rounded),
      title: Row(
        children: [
          Flexible(child: Text(name, overflow: TextOverflow.ellipsis)),
          if (isCurrent) ...[
            const SizedBox(width: 8),
            Text(
              l10n.thisDevice,
              style: theme.textTheme.labelMedium
                  ?.copyWith(color: theme.colorScheme.primary),
            ),
          ],
        ],
      ),
      subtitle: (country?.isNotEmpty ?? false) ? Text(country!) : null,
      trailing: isCurrent
          ? null
          : _removing.contains(device.sessionId)
              ? const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : IconButton(
                  tooltip: l10n.removeDevice,
                  icon: Icon(
                    Icons.delete_outline_rounded,
                    color: theme.colorScheme.error,
                  ),
                  onPressed: () => _confirmRemove(device, name),
                ),
    );
  }
}
