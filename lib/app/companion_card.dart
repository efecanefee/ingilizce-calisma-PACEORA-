import 'package:flutter/material.dart';

import '../data/companion.dart';
import 'companion_scope.dart';
import 'mascot.dart';
import 'motion.dart';
import 'theme.dart';

/// Pace/Paci seçim kartı: arkadaşın çizimi ve adı; seçiliyse vurgu
/// renginde çerçeve ve onay işareti.
class CompanionCard extends StatelessWidget {
  const CompanionCard({
    super.key,
    required this.companion,
    required this.selected,
    required this.onTap,
    this.mascotSize = 92,
  });

  final Companion companion;
  final bool selected;
  final VoidCallback onTap;
  final double mascotSize;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final accent = context.pace.accent;
    return Semantics(
      button: true,
      selected: selected,
      label: '${companion.displayName} ile çalış',
      excludeSemantics: true,
      child: AnimatedContainer(
        duration: Motion.fast,
        decoration: BoxDecoration(
          color: selected
              ? accent.withValues(alpha: 0.14)
              : scheme.surfaceContainerHighest.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected ? accent : scheme.outline.withValues(alpha: 0.4),
            width: selected ? 2 : 1,
          ),
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8, 12, 8, 10),
              child: Column(
                children: [
                  // Kart, seçimden bağımsız olarak kendi arkadaşını gösterir.
                  CompanionScope(
                    companion: companion,
                    child: PaceMascot(size: mascotSize, animate: selected),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (selected) ...[
                        Icon(Icons.check_circle_rounded, size: 18, color: accent),
                        const SizedBox(width: 6),
                      ],
                      Text(
                        companion.displayName,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
