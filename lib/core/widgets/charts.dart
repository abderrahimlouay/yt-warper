import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Vertical bar chart for counts (UI_UX_SPEC §7): the axis starts at zero,
/// there are no 3-D effects or dual axes, and a text summary is exposed to
/// screen readers.
class BarChart extends StatelessWidget {
  const BarChart({
    required this.values,
    required this.semanticsLabel,
    this.labels = const {},
    this.highlightIndex,
    this.height = 140,
    super.key,
  });

  final List<int> values;

  /// Labels drawn under selected bar indices.
  final Map<int, String> labels;
  final int? highlightIndex;
  final double height;
  final String semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textStyle = Theme.of(context).textTheme.labelSmall!
        .copyWith(color: scheme.onSurfaceVariant);
    return Semantics(
      label: semanticsLabel,
      excludeSemantics: true,
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: CustomPaint(
          painter: _BarPainter(
            values: values,
            labels: labels,
            highlightIndex: highlightIndex,
            barColor: scheme.primary.withValues(alpha: 0.55),
            highlightColor: scheme.primary,
            axisColor: scheme.outlineVariant,
            textStyle: textStyle,
            textDirection: Directionality.of(context),
          ),
        ),
      ),
    );
  }
}

class _BarPainter extends CustomPainter {
  _BarPainter({
    required this.values,
    required this.labels,
    required this.highlightIndex,
    required this.barColor,
    required this.highlightColor,
    required this.axisColor,
    required this.textStyle,
    required this.textDirection,
  });

  final List<int> values;
  final Map<int, String> labels;
  final int? highlightIndex;
  final Color barColor;
  final Color highlightColor;
  final Color axisColor;
  final TextStyle textStyle;
  final TextDirection textDirection;

  @override
  void paint(Canvas canvas, Size size) {
    if (values.isEmpty) return;
    const labelHeight = 16.0;
    final chartHeight = size.height - labelHeight;
    final maxValue = values.fold<int>(0, math.max);
    final slot = size.width / values.length;
    final barWidth = math.max(1.0, slot * (values.length > 40 ? 0.85 : 0.7));
    final axis = Paint()
      ..color = axisColor
      ..strokeWidth = 1;
    canvas.drawLine(
      Offset(0, chartHeight),
      Offset(size.width, chartHeight),
      axis,
    );
    for (var i = 0; i < values.length; i++) {
      final v = values[i];
      final x = i * slot + (slot - barWidth) / 2;
      if (v > 0 && maxValue > 0) {
        final h = math.max(2.0, chartHeight * v / maxValue);
        final rect = RRect.fromRectAndCorners(
          Rect.fromLTWH(x, chartHeight - h, barWidth, h),
          topLeft: Radius.circular(math.min(4, barWidth / 2)),
          topRight: Radius.circular(math.min(4, barWidth / 2)),
        );
        canvas.drawRRect(
          rect,
          Paint()..color = i == highlightIndex ? highlightColor : barColor,
        );
      }
      final label = labels[i];
      if (label != null) {
        final tp = TextPainter(
          text: TextSpan(text: label, style: textStyle),
          textDirection: textDirection,
          maxLines: 1,
        )..layout();
        final double lx = (x + barWidth / 2 - tp.width / 2)
            .clamp(0.0, math.max(0.0, size.width - tp.width))
            .toDouble();
        tp.paint(canvas, Offset(lx, chartHeight + 2));
      }
    }
  }

  @override
  bool shouldRepaint(_BarPainter old) =>
      old.values != values ||
      old.highlightIndex != highlightIndex ||
      old.barColor != barColor;
}

/// One row of a ranked list with a proportional bar.
class RankedBar extends StatelessWidget {
  const RankedBar({
    required this.label,
    required this.value,
    required this.fraction,
    this.detail,
    this.onTap,
    super.key,
  });

  final String label;
  final String value;
  final double fraction;
  final String? detail;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
                const SizedBox(width: 8),
                Text(value, style: theme.textTheme.labelLarge),
              ],
            ),
            const SizedBox(height: 4),
            // Decorative; the label and value above carry the information.
            ExcludeSemantics(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: fraction.clamp(0, 1),
                  minHeight: 6,
                  backgroundColor: theme.colorScheme.surfaceContainerHighest,
                ),
              ),
            ),
            if (detail != null) ...[
              const SizedBox(height: 2),
              Text(
                detail!,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// "About this number" sheet (PRODUCT_REQUIREMENTS FR-29).
Future<void> showMetricInfo(
  BuildContext context, {
  required String title,
  required String body,
}) => showModalBottomSheet<void>(
  context: context,
  showDragHandle: true,
  builder: (context) => SafeArea(
    child: Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          Text(body, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    ),
  ),
);

/// A titled card section.
class SectionCard extends StatelessWidget {
  const SectionCard({
    required this.title,
    required this.child,
    this.trailing,
    this.onInfo,
    super.key,
  });

  final String title;
  final Widget child;
  final Widget? trailing;
  final VoidCallback? onInfo;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: Text(title, style: theme.textTheme.titleMedium),
                  ),
                  ?trailing,
                  if (onInfo != null)
                    IconButton(
                      tooltip: 'About this',
                      icon: const Icon(Icons.info_outline, size: 20),
                      onPressed: onInfo,
                    ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            child,
          ],
        ),
      ),
    );
  }
}
