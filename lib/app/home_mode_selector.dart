part of 'home.dart';

class ModeSelector extends StatelessWidget {
  const ModeSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: () {
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: colorScheme.surface,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          builder: (ctx) {
            return const SafeArea(
              child: SingleChildScrollView(child: _ModeList()),
            );
          },
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: colorScheme.brightness == Brightness.dark
              ? colorScheme.surfaceOverlayLight
              : colorScheme.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: colorScheme.borderLight),
        ),
        child: BlocSelector<ChoiceCubit, Choice, DefaultRouteMode>(
          selector: (state) => state.routeMode,
          builder: (ctx, currentMode) {
            return Row(
              children: [
                Container(
                  width: 28,
                  height: 28,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: colorScheme.primary.withOpacity(0.2),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: colorScheme.primary.withOpacity(0.3),
                      width: 1.5,
                    ),
                  ),
                  child: Icon(
                    Icons.route_rounded,
                    size: 16,
                    color: colorScheme.primary,
                  ),
                ),
                const SizedBox(width: 15),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.mode,
                      style: TextStyle(
                        color: colorScheme.onSurface.withOpacity(0.70),
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      currentMode.toLocalString(AppLocalizations.of(context)!),
                      style: TextStyle(
                        color: colorScheme.onSurface,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                // Icon(
                //   Icons.keyboard_arrow_up_rounded,
                //   color: colorScheme.onSurface.withOpacity(0.70),
                // ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _ModeList extends StatelessWidget {
  const _ModeList();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final currentMode = context.read<ChoiceCubit>().state.routeMode;
    final authUser = context.read<AuthRepo>().user;
    final isFreeUser = authUser?.plan == SubscriptionPlan.free;
    final isInChina = userInChina(context.read<SharedPreferences>());
    final modes = DefaultRouteMode.availableModes(
      isAndroid: Platform.isAndroid,
    );

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context)!.selectRouteMode,
            style: textTheme.titleLarge?.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          for (final mode in modes)
            _ModeTile(
              mode: mode,
              isSelected: mode == currentMode,
              isSelectable:
                  !isFreeUser ||
                  (isInChina
                      ? mode == DefaultRouteMode.gfw ||
                            mode == DefaultRouteMode.cn
                      : mode == DefaultRouteMode.proxyAll),
            ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: () {
                Navigator.pop(context);
                context.push('/route');
              },
              icon: const Icon(Icons.tune),
              label: Text(AppLocalizations.of(context)!.advanced),
            ),
          ),
        ],
      ),
    );
  }
}

class _ModeTile extends StatelessWidget {
  const _ModeTile({
    required this.mode,
    required this.isSelected,
    required this.isSelectable,
  });

  final DefaultRouteMode mode;
  final bool isSelected;
  final bool isSelectable;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final titleColor = !isSelectable
        ? colorScheme.onSurface.withOpacity(0.38)
        : isSelected
        ? colorScheme.primary
        : colorScheme.onSurface;
    final subtitleColor = !isSelectable
        ? colorScheme.onSurface.withOpacity(0.28)
        : colorScheme.onSurface.withOpacity(0.70);

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: isSelected
            ? colorScheme.primary.withOpacity(0.1)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: isSelected
            ? Border.all(
                color: colorScheme.primary.withOpacity(0.3),
                width: 1.5,
              )
            : null,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: ListTile(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          enabled: isSelectable,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),
          title: Text(
            mode.toLocalString(AppLocalizations.of(context)!),
            style: TextStyle(
              color: titleColor,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              fontSize: 15,
            ),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              mode.description(context),
              style: TextStyle(color: subtitleColor, fontSize: 12),
            ),
          ),
          trailing: isSelected
              ? Icon(
                  Icons.check_circle_rounded,
                  color: isSelectable
                      ? colorScheme.primary
                      : colorScheme.primary.withOpacity(0.45),
                  size: 24,
                )
              : null,
          onTap: isSelectable
              ? () {
                  final currentMode = context
                      .read<ChoiceCubit>()
                      .state
                      .routeMode;
                  if (mode != currentMode) {
                    context.read<ChoiceCubit>().changeRouteMode(mode);
                  }
                  Navigator.pop(context);
                }
              : null,
        ),
      ),
    );
  }
}
