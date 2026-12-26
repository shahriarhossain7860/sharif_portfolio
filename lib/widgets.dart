import 'package:flutter/material.dart';

import 'animations.dart';
import 'theme.dart';

enum SectionId {
  about,
  experience,
  projects,
  packages,
  skills,
  education,
  contact
}

extension SectionLabel on SectionId {
  String get label => switch (this) {
        SectionId.about => 'About',
        SectionId.experience => 'Experience',
        SectionId.projects => 'Projects',
        SectionId.packages => 'Packages',
        SectionId.skills => 'Skills',
        SectionId.education => 'Education',
        SectionId.contact => 'Contact',
      };

  String get indexTag => switch (this) {
        SectionId.about => '01',
        SectionId.experience => '02',
        SectionId.projects => '03',
        SectionId.packages => '04',
        SectionId.skills => '05',
        SectionId.education => '06',
        SectionId.contact => '07',
      };
}

const double maxPageWidth = 1220;

double pagePadding(double width) =>
    width < 720 ? 20 : (width < 1100 ? 36 : 56);

/// Width available to content inside [Constrained].
double contentWidth(BuildContext context) {
  final w = MediaQuery.sizeOf(context).width;
  final capped = w < maxPageWidth ? w : maxPageWidth;
  return capped - 2 * pagePadding(w);
}

/// Centres content, caps its width and applies responsive side padding.
class Constrained extends StatelessWidget {
  const Constrained({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: maxPageWidth),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: pagePadding(w)),
          child: child,
        ),
      ),
    );
  }
}

/// Modern section container with numbered eyebrow tag, gradient divider accent,
/// optional intro paragraph, and viewport-aware reveal animation.
class SectionShell extends StatelessWidget {
  const SectionShell({
    super.key,
    required this.eyebrow,
    required this.title,
    required this.child,
    this.intro,
    this.background,
    this.scrollListenable,
  });

  final String eyebrow;
  final String title;
  final String? intro;
  final Widget child;
  final Color? background;
  final Listenable? scrollListenable;

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 760;

    final header = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 28,
              height: 2,
              decoration: BoxDecoration(
                gradient: Palette.tealGradient,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 12),
            Flexible(
              child: Text(
                eyebrow.toUpperCase(),
                style: AppText.mono(12.5, color: Palette.cyan, ls: 1.8),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Semantics(
          header: true,
          child: Text(
            title,
            style: AppText.display(
              wide ? 48 : 34,
              ls: -1.2,
              h: 1.06,
            ),
          ),
        ),
        if (intro != null) ...[
          const SizedBox(height: 14),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 660),
            child: Text(intro!, style: AppText.body(wide ? 17.5 : 16)),
          ),
        ],
      ],
    );

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: background,
        border: background != null
            ? const Border(
                top: BorderSide(color: Palette.line, width: 1),
                bottom: BorderSide(color: Palette.line, width: 1),
              )
            : null,
      ),
      padding: EdgeInsets.symmetric(vertical: wide ? 96 : 64),
      child: Constrained(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ScrollReveal(
              scrollListenable: scrollListenable,
              child: header,
            ),
            SizedBox(height: wide ? 48 : 32),
            child,
          ],
        ),
      ),
    );
  }
}

/// Interactive skill/tech chip with subtle hover glow.
class TagChip extends StatefulWidget {
  const TagChip(
    this.label, {
    super.key,
    this.accent = Palette.teal,
    this.compact = false,
  });

  final String label;
  final Color accent;
  final bool compact;

  @override
  State<TagChip> createState() => _TagChipState();
}

class _TagChipState extends State<TagChip> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        padding: EdgeInsets.symmetric(
          horizontal: widget.compact ? 11 : 14,
          vertical: widget.compact ? 6 : 8,
        ),
        decoration: BoxDecoration(
          color: _hovered
              ? widget.accent.withValues(alpha: 0.16)
              : Palette.bgElevated,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: _hovered
                ? widget.accent.withValues(alpha: 0.65)
                : Palette.line,
          ),
        ),
        child: Text(
          widget.label,
          style: AppText.ui(
            widget.compact ? 12.5 : 13.5,
            color: _hovered ? Palette.ink : Palette.inkSoft,
            w: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

/// Primary gradient CTA button with tactile scale/glow hover.
class GradientCtaButton extends StatefulWidget {
  const GradientCtaButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.gradient = Palette.tealGradient,
    this.foreground = Palette.bg,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;
  final Gradient gradient;
  final Color foreground;

  @override
  State<GradientCtaButton> createState() => _GradientCtaButtonState();
}

class _GradientCtaButtonState extends State<GradientCtaButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return SelectionContainer.disabled(
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onPressed,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOut,
            transform: Matrix4.translationValues(0, _hovered ? -2 : 0, 0),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            decoration: BoxDecoration(
              gradient: widget.gradient,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Palette.teal.withValues(alpha: _hovered ? 0.45 : 0.24),
                  blurRadius: _hovered ? 24 : 14,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  widget.label,
                  style: AppText.ui(15,
                      color: widget.foreground, w: FontWeight.w700),
                ),
                if (widget.icon != null) ...[
                  const SizedBox(width: 8),
                  Icon(widget.icon, size: 18, color: widget.foreground),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
