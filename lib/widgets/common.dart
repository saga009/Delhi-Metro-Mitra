import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/metro_data.dart';
import '../l10n/strings.dart';
import '../models/metro_models.dart';
import '../theme/app_theme.dart';
import 'app_icon_painter.dart';

/// Brand mark: the same artwork as the launcher icon.
class AppLogo extends StatelessWidget {
  final double size;
  const AppLogo({super.key, this.size = 48});

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: const CustomPaint(painter: AppIconPainter()),
  );
}

/// Gradient app bar used on every inner page: back arrow, title, home.
class SubPageAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showHome;
  final bool showBack;
  final List<Widget>? actions;
  const SubPageAppBar({
    super.key,
    required this.title,
    this.showHome = true,
    this.showBack = true,
    this.actions,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 6);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: kToolbarHeight + 6,
      automaticallyImplyLeading: false,
      systemOverlayStyle: SystemUiOverlayStyle.light,
      backgroundColor: Colors.transparent,
      foregroundColor: Colors.white,
      iconTheme: const IconThemeData(color: Colors.white),
      actionsIconTheme: const IconThemeData(color: Colors.white),
      titleSpacing: showBack ? 0 : 20,
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.heroGradient,
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(22)),
        ),
      ),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(22)),
      ),
      leading: showBack
          ? IconButton(
              tooltip: tr('Back'),
              icon: const Icon(Icons.arrow_back_rounded),
              onPressed: () => Navigator.of(context).maybePop(),
            )
          : null,
      title: Text(
        title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 19,
          fontWeight: FontWeight.w800,
        ),
      ),
      actions: [
        ...?actions,
        if (showHome)
          IconButton(
            tooltip: tr('Home'),
            icon: const Icon(Icons.home_rounded),
            onPressed: () => Navigator.of(context).popUntil((r) => r.isFirst),
          ),
        const SizedBox(width: 6),
      ],
    );
  }
}

/// Flat white card with a hairline border (the app's standard surface).
class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color color;
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.onTap,
    this.color = AppColors.card,
  });

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(18),
      side: color == AppColors.card
          ? const BorderSide(color: AppColors.border)
          : BorderSide.none,
    );
    return Material(
      color: color,
      shape: shape,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}

/// Icon on a soft tinted rounded square, as used across the app.
class IconBadge extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double size;
  const IconBadge({
    super.key,
    required this.icon,
    required this.color,
    this.size = 44,
  });

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(size * 0.3),
    ),
    child: Icon(icon, color: color, size: size * 0.54),
  );
}

class LineDot extends StatelessWidget {
  final Color color;
  final double size;
  const LineDot({super.key, required this.color, this.size = 12});

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
  );
}

class LineChip extends StatelessWidget {
  final MetroLine line;
  const LineChip({super.key, required this.line});

  @override
  Widget build(BuildContext context) {
    final light = line.color.computeLuminance() > 0.5;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: line.color.withValues(alpha: light ? 0.85 : 0.18),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        tr(line.name),
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: light ? AppColors.text : line.color,
        ),
      ),
    );
  }
}

/// Origin/destination style marker: a ring inside a tinted circle.
class StationMarker extends StatelessWidget {
  final Color color;
  const StationMarker({super.key, required this.color});

  @override
  Widget build(BuildContext context) => Container(
    width: 30,
    height: 30,
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.12),
      shape: BoxShape.circle,
    ),
    child: Center(
      child: Container(
        width: 12,
        height: 12,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: color, width: 3.5),
        ),
      ),
    ),
  );
}

/// The label + station name block inside a station field.
class _FieldText extends StatelessWidget {
  final String? label;
  final String? value;
  final String placeholder;
  const _FieldText({this.label, this.value, required this.placeholder});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    children: [
      if (label != null) ...[
        Text(
          label!.toUpperCase(),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 10.5,
            letterSpacing: 1,
            fontWeight: FontWeight.w700,
            color: AppColors.muted,
          ),
        ),
        const SizedBox(height: 2),
      ],
      Text(
        value == null ? placeholder : stationName(value!),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 16,
          fontWeight: value == null ? FontWeight.w500 : FontWeight.w700,
          color: value == null ? AppColors.muted : AppColors.text,
        ),
      ),
      if (value != null && stationAltName(value!) != null)
        Text(
          stationAltName(value!)!,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w500,
            color: AppColors.muted,
          ),
        ),
    ],
  );
}

/// A station name in the app language with the other-language name below,
/// e.g. "Rajiv Chowk" over "राजीव चौक". Used wherever a station is shown.
class StationText extends StatelessWidget {
  final String station;
  final double fontSize;
  final FontWeight fontWeight;
  final Color color;
  final Color altColor;
  final bool alignEnd;
  final int? maxLines;
  const StationText(
    this.station, {
    super.key,
    this.fontSize = 15,
    this.fontWeight = FontWeight.w700,
    this.color = AppColors.text,
    this.altColor = AppColors.muted,
    this.alignEnd = false,
    this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    final alt = stationAltName(station);
    final align = alignEnd ? TextAlign.end : TextAlign.start;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: alignEnd
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: [
        Text(
          stationName(station),
          textAlign: align,
          maxLines: maxLines,
          overflow: maxLines == null ? null : TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: fontSize,
            height: 1.2,
            fontWeight: fontWeight,
            color: color,
          ),
        ),
        if (alt != null)
          Padding(
            padding: const EdgeInsets.only(top: 1),
            child: Text(
              alt,
              textAlign: align,
              maxLines: maxLines,
              overflow: maxLines == null ? null : TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: fontSize * 0.8,
                height: 1.2,
                fontWeight: FontWeight.w500,
                color: altColor,
              ),
            ),
          ),
      ],
    );
  }
}

/// Single station selector card that opens the station picker.
class StationField extends StatelessWidget {
  final String? label;

  /// Selected station, or null to show [placeholder].
  final String? value;
  final String? placeholder;
  final Color iconColor;
  final VoidCallback onTap;
  const StationField({
    super.key,
    this.label,
    required this.value,
    this.placeholder,
    required this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          StationMarker(color: iconColor),
          const SizedBox(width: 12),
          Expanded(
            child: _FieldText(
              label: label,
              value: value,
              placeholder: placeholder ?? tr('Select station'),
            ),
          ),
          const Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.muted),
        ],
      ),
    );
  }
}

class SwapButton extends StatelessWidget {
  final VoidCallback? onTap;
  const SwapButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.primaryLight,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: const Padding(
          padding: EdgeInsets.all(10),
          child: Icon(Icons.swap_vert_rounded, color: AppColors.primary),
        ),
      ),
    );
  }
}

/// From / To journey card with a swap button, used on several screens.
/// [footer] (e.g. a Find Route button) is shown inside the card.
class FromToSelector extends StatelessWidget {
  final String? from;
  final String? to;
  final ValueChanged<String> onFrom;
  final ValueChanged<String> onTo;
  final VoidCallback onSwap;
  final Widget? footer;
  const FromToSelector({
    super.key,
    required this.from,
    required this.to,
    required this.onFrom,
    required this.onTo,
    required this.onSwap,
    this.footer,
  });

  @override
  Widget build(BuildContext context) {
    Widget field(
      String label,
      String? value,
      String ph,
      Color c,
      String t,
      ValueChanged<String> on,
    ) => InkWell(
      onTap: () async {
        final s = await pickStation(context, title: t);
        if (s != null) on(s);
      },
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8, 8, 56, 8),
        child: Row(
          children: [
            StationMarker(color: c),
            const SizedBox(width: 12),
            Expanded(
              child: _FieldText(label: label, value: value, placeholder: ph),
            ),
          ],
        ),
      ),
    );

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryDark.withValues(alpha: 0.12),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.centerRight,
            children: [
              Column(
                children: [
                  field(
                    tr('From'),
                    from,
                    tr('Choose origin station'),
                    AppColors.primary,
                    tr('Select origin'),
                    onFrom,
                  ),
                  Row(
                    children: [
                      const SizedBox(width: 21),
                      Column(
                        children: List.generate(
                          3,
                          (_) => Container(
                            width: 2,
                            height: 4,
                            margin: const EdgeInsets.symmetric(vertical: 1.5),
                            color: AppColors.border,
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),
                      const Expanded(child: Divider(height: 1, endIndent: 56)),
                    ],
                  ),
                  field(
                    tr('To'),
                    to,
                    tr('Choose destination station'),
                    AppColors.danger,
                    tr('Select destination'),
                    onTo,
                  ),
                ],
              ),
              SwapButton(onTap: from == null && to == null ? null : onSwap),
            ],
          ),
          ?footer,
        ],
      ),
    );
  }
}

Future<String?> pickStation(BuildContext context, {String? title}) {
  return Navigator.of(context).push<String>(
    MaterialPageRoute(
      builder: (_) => StationPickerPage(title: title ?? tr('Select station')),
    ),
  );
}

class StationPickerPage extends StatefulWidget {
  final String title;
  const StationPickerPage({super.key, required this.title});

  @override
  State<StationPickerPage> createState() => _StationPickerPageState();
}

class _StationPickerPageState extends State<StationPickerPage> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final q = _query.toLowerCase().trim();
    // Matches English or Hindi names.
    final names = MetroData.stationNames
        .where(
          (n) =>
              q.isEmpty ||
              n.toLowerCase().contains(q) ||
              stationHi(n).contains(q),
        )
        .toList();
    return Scaffold(
      appBar: SubPageAppBar(title: widget.title, showHome: false),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
            child: TextField(
              autofocus: true,
              onChanged: (v) => setState(() => _query = v),
              decoration: InputDecoration(
                hintText: tr('Search station (English / हिंदी)'),
                prefixIcon: const Icon(Icons.search_rounded),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: AppColors.border),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: AppColors.border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(
                    color: AppColors.primary,
                    width: 1.5,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: names.isEmpty
                ? Center(child: Text(tr('No station found')))
                : ListView.separated(
                    itemCount: names.length,
                    separatorBuilder: (_, _) =>
                        const Divider(indent: 16, endIndent: 16),
                    itemBuilder: (_, i) {
                      final st = MetroData.stations[names[i]]!;
                      return ListTile(
                        title: StationText(
                          st.name,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 3),
                          child: Text(
                            st.uniqueLineNames.map(tr).join(' • '),
                            style: const TextStyle(fontSize: 12),
                          ),
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            for (final c in {for (final l in st.lines) l.color})
                              Padding(
                                padding: const EdgeInsets.only(left: 4),
                                child: LineDot(color: c, size: 10),
                              ),
                          ],
                        ),
                        onTap: () => Navigator.of(context).pop(st.name),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String text;
  final IconData? icon;
  const SectionTitle(this.text, {super.key, this.icon});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          if (icon != null) ...[
            Icon(icon, size: 20, color: AppColors.primary),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Text(
              text,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ),
    );
  }
}

/// Validates the From/To pair and opens route results. Shared by every
/// screen with a "Find Route" button.
void openRouteIfValid(
  BuildContext context,
  String? from,
  String? to,
  Widget Function(String from, String to) builder,
) {
  final msg = from == null && to == null
      ? tr('Select origin and destination stations')
      : from == null
      ? tr('Select an origin station')
      : to == null
      ? tr('Select a destination station')
      : from == to
      ? tr('Origin and destination are the same')
      : null;
  if (msg != null) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(msg)));
    return;
  }
  Navigator.of(
    context,
  ).push(MaterialPageRoute(builder: (_) => builder(from!, to!)));
}
