import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'animations.dart';
import 'data.dart';
import 'links.dart';
import 'theme.dart';
import 'widgets.dart';

// ===========================================================================
// Navigation Bar + Scroll Progress Line
// ===========================================================================
class NavBar extends StatelessWidget {
  const NavBar({
    super.key,
    required this.onNavigate,
    required this.onTop,
    required this.onMenu,
    required this.activeSection,
    required this.scrollProgress,
  });

  final void Function(SectionId) onNavigate;
  final VoidCallback onTop;
  final VoidCallback onMenu;
  final SectionId? activeSection;
  final double scrollProgress;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final wide = width >= 1140;

    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          decoration: BoxDecoration(
            color: Palette.bg.withValues(alpha: 0.84),
            border: const Border(
              bottom: BorderSide(color: Palette.line, width: 1),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Constrained(
                child: SizedBox(
                  height: 70,
                  child: Row(
                    children: [
                      // Brand mark
                      MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: GestureDetector(
                          onTap: onTop,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 36,
                                height: 36,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  gradient: Palette.tealGradient,
                                  borderRadius: BorderRadius.circular(10),
                                  boxShadow: [
                                    BoxShadow(
                                      color:
                                          Palette.teal.withValues(alpha: 0.35),
                                      blurRadius: 12,
                                    ),
                                  ],
                                ),
                                child: Text(
                                  'SH',
                                  style: AppText.display(
                                    15,
                                    color: Palette.bg,
                                    w: FontWeight.w800,
                                    ls: -0.5,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                shortName,
                                style: AppText.display(20, ls: -0.5),
                              ),
                              const SizedBox(width: 10),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: Palette.amberSoft,
                                  borderRadius: BorderRadius.circular(999),
                                  border: Border.all(
                                    color: Palette.amber.withValues(alpha: 0.4),
                                  ),
                                ),
                                child: Text(
                                  '2+ YRS',
                                  style: AppText.mono(
                                    10.5,
                                    color: Palette.amberLight,
                                    w: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      if (wide) ...[
                        Expanded(
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  for (final s in SectionId.values)
                                    _NavLink(
                                      label: s.label,
                                      active: activeSection == s,
                                      onTap: () => onNavigate(s),
                                    ),
                                  const SizedBox(width: 10),
                                  FilledButton.icon(
                                    onPressed: downloadCv,
                                    style: FilledButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 16, vertical: 12),
                                    ),
                                    icon: const Icon(Icons.download_rounded,
                                        size: 16),
                                    label: const Text('CV'),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ] else ...[
                        const Spacer(),
                        IconButton(
                          tooltip: 'Open menu',
                          onPressed: onMenu,
                          icon: const Icon(Icons.menu_rounded,
                              color: Palette.ink),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              // Reading progress hairline
              SizedBox(
                height: 2,
                width: double.infinity,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: FractionallySizedBox(
                    widthFactor: scrollProgress.clamp(0.0, 1.0),
                    child: Container(
                      decoration: const BoxDecoration(
                        gradient: Palette.heroGradient,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavLink extends StatefulWidget {
  const _NavLink({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final highlighted = widget.active || _hovered;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          margin: const EdgeInsets.symmetric(horizontal: 2),
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
          decoration: BoxDecoration(
            color: widget.active
                ? Palette.teal.withValues(alpha: 0.14)
                : (_hovered
                    ? Palette.surface.withValues(alpha: 0.8)
                    : Colors.transparent),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: widget.active
                  ? Palette.teal.withValues(alpha: 0.45)
                  : Colors.transparent,
            ),
          ),
          child: Text(
            widget.label,
            style: AppText.ui(
              14,
              color: highlighted ? Palette.ink : Palette.inkSoft,
              w: widget.active ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}

class MenuDrawer extends StatelessWidget {
  const MenuDrawer({super.key, required this.onSelect});

  final void Function(SectionId) onSelect;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Palette.bgElevated,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(shortName, style: AppText.display(22)),
                  const Spacer(),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded, color: Palette.ink),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ShimmerBadge(
                accent: Palette.amber,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const PulsingBeacon(color: Palette.amber, size: 7),
                    const SizedBox(width: 8),
                    Text(
                      '2+ Years Experience',
                      style: AppText.mono(12, color: Palette.amberLight),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: ListView(
                  children: [
                    for (final s in SectionId.values)
                      ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 2),
                        leading: Text(
                          s.indexTag,
                          style: AppText.mono(12.5, color: Palette.teal),
                        ),
                        title: Text(
                          s.label,
                          style: AppText.display(22, ls: -0.4),
                        ),
                        onTap: () => onSelect(s),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: downloadCv,
                  icon: const Icon(Icons.download_rounded, size: 18),
                  label: const Text('Download CV'),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  _SocialChip(
                    icon: Icons.code_rounded,
                    label: 'GitHub',
                    onTap: () => openLink(githubUrl),
                  ),
                  const SizedBox(width: 10),
                  _SocialChip(
                    icon: Icons.work_outline_rounded,
                    label: 'LinkedIn',
                    onTap: () => openLink(linkedinUrl),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ===========================================================================
// Hero Section (2+ Years Badge, Typewriter, 3D Phone, Animated KPI Counters)
// ===========================================================================
class HeroSection extends StatelessWidget {
  const HeroSection({
    super.key,
    required this.onProjects,
    required this.onContact,
    required this.introCompleted,
  });

  final VoidCallback onProjects;
  final VoidCallback onContact;
  final bool introCompleted;

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final wide = w >= 940;
    final nameSize =
        w >= 1140 ? 84.0 : (w >= 940 ? 68.0 : (w >= 600 ? 62.0 : 44.0));

    final leftColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Immediate 2+ Years Experience shimmering hero badge
        ShimmerBadge(
          accent: Palette.amber,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const PulsingBeacon(color: Palette.amber, size: 7.5),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  wide
                      ? '2+ YEARS EXPERIENCE  ·  FLUTTER & FLAME ENGINEER'
                      : '2+ YEARS EXPERIENCE · FLUTTER',
                  style: AppText.mono(
                    wide ? 12 : 11,
                    color: Palette.amberLight,
                    w: FontWeight.w700,
                    ls: 1.0,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Semantics(
          header: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Sharif Shahriar',
                style: AppText.display(
                  nameSize,
                  h: 0.96,
                  ls: -nameSize * 0.032,
                ),
              ),
              GradientText(
                'Hossain.',
                gradient: Palette.heroGradient,
                style: AppText.display(
                  nameSize,
                  h: 0.98,
                  ls: -nameSize * 0.032,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        // Dynamic typewriter role ticker
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: Palette.surface.withValues(alpha: 0.85),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Palette.line),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '> ',
                style: AppText.mono(wide ? 18 : 15, color: Palette.teal),
              ),
              Flexible(
                child: RoleTypewriter(
                  items: roleTickerItems,
                  style: AppText.mono(
                    wide ? 18 : 14.5,
                    color: Palette.cyan,
                    w: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Text(heroIntro, style: AppText.body(wide ? 17.5 : 16)),
        ),
        const SizedBox(height: 30),
        SelectionContainer.disabled(
          child: Wrap(
            spacing: 12,
            runSpacing: 12,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              GradientCtaButton(
                label: 'Explore Projects',
                icon: Icons.arrow_downward_rounded,
                onPressed: onProjects,
              ),
              OutlinedButton.icon(
                onPressed: downloadCv,
                icon: const Icon(Icons.download_rounded, size: 18),
                label: const Text('Download CV'),
              ),
              OutlinedButton.icon(
                onPressed: onContact,
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Palette.teal.withValues(alpha: 0.45)),
                  foregroundColor: Palette.cyan,
                ),
                icon: const Icon(Icons.mail_outline_rounded, size: 18),
                label: const Text('Hire / Contact'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 26),
        SelectionContainer.disabled(
          child: Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _SocialChip(
                icon: Icons.code_rounded,
                label: 'GitHub',
                onTap: () => openLink(githubUrl),
              ),
              _SocialChip(
                icon: Icons.work_outline_rounded,
                label: 'LinkedIn',
                onTap: () => openLink(linkedinUrl),
              ),
              _SocialChip(
                icon: Icons.location_on_outlined,
                label: 'Dhaka, BD · Remote Ready',
                onTap: onContact,
              ),
            ],
          ),
        ),
      ],
    );

    final phoneShowcase = _HeroPhoneShowcase(width: wide ? 290 : 230);

    return Padding(
      padding: EdgeInsets.only(
        top: wide ? 56 : 32,
        bottom: wide ? 64 : 44,
      ),
      child: Constrained(
        child: Column(
          children: [
            if (wide)
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(flex: 6, child: leftColumn),
                  const SizedBox(width: 48),
                  Expanded(flex: 4, child: Center(child: phoneShowcase)),
                ],
              )
            else
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  leftColumn,
                  const SizedBox(height: 52),
                  Center(child: phoneShowcase),
                ],
              ),
            SizedBox(height: wide ? 58 : 42),
            // Animated KPI Metrics Strip
            _HeroStatsStrip(active: introCompleted),
          ],
        ),
      ),
    );
  }
}

class _HeroPhoneShowcase extends StatelessWidget {
  const _HeroPhoneShowcase({required this.width});

  final double width;

  @override
  Widget build(BuildContext context) {
    final height = width * 1.9;
    final compact = MediaQuery.sizeOf(context).width < 520;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 16 : 32,
        vertical: 16,
      ),
      child: Interactive3DTilt(
        child: SizedBox(
          width: width,
          height: height,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              // Ambient glow behind phone
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(56),
                    boxShadow: [
                      BoxShadow(
                        color: Palette.teal.withValues(alpha: 0.28),
                        blurRadius: 72,
                        spreadRadius: 6,
                        offset: const Offset(-16, 12),
                      ),
                      BoxShadow(
                        color: Palette.amber.withValues(alpha: 0.16),
                        blurRadius: 64,
                        spreadRadius: 2,
                        offset: const Offset(20, -14),
                      ),
                    ],
                  ),
                ),
              ),
              // Outer gradient metallic rim
              Container(
                width: width,
                height: height,
                padding: const EdgeInsets.all(2.4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(46),
                  gradient: LinearGradient(
                    colors: [
                      Palette.cyan.withValues(alpha: 0.7),
                      Palette.lineStrong,
                      Palette.amber.withValues(alpha: 0.6),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Container(
                  padding: const EdgeInsets.all(9),
                  decoration: BoxDecoration(
                    color: const Color(0xFF060B10),
                    borderRadius: BorderRadius.circular(43.5),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(35),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(
                          'assets/images/sharif_blazer.jpg',
                          fit: BoxFit.cover,
                          alignment: const Alignment(0.18, -0.05),
                          semanticLabel: 'Portrait of Sharif Shahriar Hossain',
                        ),
                        // Bottom vignette for sleek overlay
                        Positioned.fill(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.transparent,
                                  Colors.transparent,
                                  Palette.bg.withValues(alpha: 0.88),
                                ],
                                stops: const [0.0, 0.58, 1.0],
                              ),
                            ),
                          ),
                        ),
                        // Dynamic Island notch
                        Align(
                          alignment: Alignment.topCenter,
                          child: Container(
                            margin: const EdgeInsets.only(top: 10),
                            width: 78,
                            height: 22,
                            decoration: BoxDecoration(
                              color: Colors.black,
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                        // Bottom status caption inside phone screen
                        Positioned(
                          left: 14,
                          right: 14,
                          bottom: 16,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 10),
                            decoration: BoxDecoration(
                              color: Palette.bg.withValues(alpha: 0.75),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.12),
                              ),
                            ),
                            child: Row(
                              children: [
                                const PulsingBeacon(
                                    color: Palette.emerald, size: 7),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        'Open to Opportunities',
                                        style: AppText.ui(12.5,
                                            w: FontWeight.w700),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      Text(
                                        'Flutter & Flame Engineer',
                                        style: AppText.mono(10,
                                            color: Palette.inkSoft),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              // Floating badge top-left: 2+ Years Experience
              Positioned(
                left: compact ? -14 : -34,
                top: 34,
                child: FloatingBob(
                  amplitude: 6,
                  duration: const Duration(milliseconds: 3200),
                  child: GlassContainer(
                    borderRadius: 16,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    borderColor: Palette.amber.withValues(alpha: 0.5),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(7),
                          decoration: BoxDecoration(
                            color: Palette.amber.withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(
                            Icons.workspace_premium_rounded,
                            color: Palette.amberLight,
                            size: 18,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '2+ Years',
                              style: AppText.display(
                                16,
                                color: Palette.amberLight,
                                ls: -0.3,
                              ),
                            ),
                            Text(
                              'Experience',
                              style: AppText.mono(10.5, color: Palette.inkSoft),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              // Floating badge mid-right: 5 Live Apps
              Positioned(
                right: compact ? -14 : -34,
                top: compact ? 156 : 212,
                child: FloatingBob(
                  amplitude: 7,
                  phaseOffset: 0.35,
                  duration: const Duration(milliseconds: 3600),
                  child: GlassContainer(
                    borderRadius: 16,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    borderColor: Palette.teal.withValues(alpha: 0.55),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(7),
                          decoration: BoxDecoration(
                            color: Palette.teal.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(
                            Icons.verified_rounded,
                            color: Palette.cyan,
                            size: 18,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '5 Live Apps',
                              style: AppText.display(16, ls: -0.3),
                            ),
                            Text(
                              'Play & App Store',
                              style: AppText.mono(10.5, color: Palette.cyan),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              // Floating badge lower-left: 1 pub.dev Package
              Positioned(
                left: compact ? -14 : -34,
                bottom: compact ? 92 : 104,
                child: FloatingBob(
                  amplitude: 6,
                  phaseOffset: 0.7,
                  duration: const Duration(milliseconds: 3900),
                  child: GlassContainer(
                    borderRadius: 16,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    borderColor:
                        const Color(0xFF818CF8).withValues(alpha: 0.55),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(7),
                          decoration: BoxDecoration(
                            color:
                                const Color(0xFF818CF8).withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(
                            Icons.inventory_2_rounded,
                            color: Color(0xFFA5B4FC),
                            size: 18,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '1 Package',
                              style: AppText.display(16, ls: -0.3),
                            ),
                            Text(
                              'pub.dev · MIT',
                              style: AppText.mono(
                                10.5,
                                color: const Color(0xFFA5B4FC),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroStatsStrip extends StatelessWidget {
  const _HeroStatsStrip({required this.active});

  final bool active;

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final cols = w >= 1060 ? 5 : (w >= 640 ? 3 : (w >= 460 ? 2 : 1));
    const gap = 14.0;

    return LayoutBuilder(
      builder: (context, constraints) {
        final itemWidth = (constraints.maxWidth - gap * (cols - 1)) / cols;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (var i = 0; i < heroStats.length; i++)
              SizedBox(
                width: itemWidth,
                child: _StatCard(
                  metric: heroStats[i],
                  active: active,
                  compact: cols >= 5,
                  delay: Duration(milliseconds: i * 115),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.metric,
    required this.active,
    required this.delay,
    this.compact = false,
  });

  final StatMetric metric;
  final bool active;
  final Duration delay;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return HoverLiftCard(
      accent: metric.accent,
      borderRadius: 18,
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 16 : 20,
        vertical: compact ? 18 : 20,
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CountUpNumber(
                    target: metric.target,
                    suffix: metric.suffix,
                    active: active,
                    delay: delay,
                    style: AppText.display(
                      compact ? 32 : 36,
                      color: metric.highlight ? Palette.amberLight : Palette.ink,
                      ls: -1.0,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: metric.accent,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: metric.accent.withValues(alpha: 0.65),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                metric.label,
                style: AppText.ui(15, w: FontWeight.w700),
              ),
              const SizedBox(height: 2),
              Text(
                metric.sublabel,
                style: AppText.body(13, color: Palette.inkMuted),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SocialChip extends StatefulWidget {
  const _SocialChip({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  State<_SocialChip> createState() => _SocialChipState();
}

class _SocialChipState extends State<_SocialChip> {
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
          onTap: widget.onTap,
          child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
          decoration: BoxDecoration(
            color: _hovered
                ? Palette.teal.withValues(alpha: 0.14)
                : Palette.surface.withValues(alpha: 0.65),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: _hovered
                  ? Palette.teal.withValues(alpha: 0.5)
                  : Palette.line,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                widget.icon,
                size: 16,
                color: _hovered ? Palette.cyan : Palette.inkSoft,
              ),
              const SizedBox(width: 7),
              Flexible(
                child: Text(
                  widget.label,
                  style: AppText.ui(
                    13,
                    color: _hovered ? Palette.ink : Palette.inkSoft,
                    w: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
        ),
      ),
    );
  }
}

// ===========================================================================
// About Section
// ===========================================================================
class AboutSection extends StatelessWidget {
  const AboutSection({super.key, this.scrollListenable});

  final Listenable? scrollListenable;

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 880;

    final photoCard = ScrollReveal(
      scrollListenable: scrollListenable,
      child: HoverLiftCard(
        accent: Palette.teal,
        borderRadius: 24,
        padding: const EdgeInsets.all(14),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Container(
                color: const Color(0xFFEAF1F5),
                child: AspectRatio(
                  aspectRatio: 472 / 560,
                  child: Image.asset(
                    'assets/images/sharif_formal.jpg',
                    fit: BoxFit.cover,
                    alignment: Alignment.topCenter,
                    semanticLabel: 'Formal photo of Sharif Shahriar Hossain',
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                const PulsingBeacon(color: Palette.emerald, size: 7),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Merul Badda, Dhaka',
                    style: AppText.ui(13.5, w: FontWeight.w600),
                  ),
                ),
                Text(
                  'BSc CSE',
                  style: AppText.mono(11.5, color: Palette.cyan),
                ),
              ],
            ),
          ],
        ),
      ),
    );

    final copyColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < aboutParagraphs.length; i++)
          ScrollReveal(
            scrollListenable: scrollListenable,
            delay: Duration(milliseconds: i * 90),
            child: Padding(
              padding: const EdgeInsets.only(bottom: 18),
              child: Text(
                aboutParagraphs[i],
                style: AppText.body(wide ? 17.5 : 16),
              ),
            ),
          ),
        const SizedBox(height: 10),
        for (var i = 0; i < aboutFacts.length; i++)
          ScrollReveal(
            scrollListenable: scrollListenable,
            delay: Duration(milliseconds: 140 + i * 60),
            child: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _AboutFactTile(fact: aboutFacts[i]),
            ),
          ),
      ],
    );

    return SectionShell(
      eyebrow: '01 / About',
      title: 'Building reliable mobile apps & games from pixel to store.',
      background: Palette.bgElevated,
      scrollListenable: scrollListenable,
      child: wide
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: 310, child: photoCard),
                const SizedBox(width: 52),
                Expanded(child: copyColumn),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 280),
                  child: photoCard,
                ),
                const SizedBox(height: 32),
                copyColumn,
              ],
            ),
    );
  }
}

class _AboutFactTile extends StatelessWidget {
  const _AboutFactTile({required this.fact});

  final AboutFact fact;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Palette.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Palette.line),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Palette.tealSoft,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(fact.icon, size: 18, color: Palette.cyan),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  fact.label.toUpperCase(),
                  style: AppText.mono(11, color: Palette.inkMuted, ls: 1.2),
                ),
                const SizedBox(height: 3),
                Text(
                  fact.value,
                  style: AppText.ui(15, color: Palette.ink, w: FontWeight.w500),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ===========================================================================
// Experience Section (Animated Glowing Timeline + Live Current Role Beacon)
// ===========================================================================
class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key, this.scrollListenable});

  final Listenable? scrollListenable;

  @override
  Widget build(BuildContext context) {
    return SectionShell(
      eyebrow: '02 / Professional Experience',
      title: '2 Years of Shipping Production Apps.',
      intro:
          'From local agencies in Dhaka to remote teams in South Korea and '
          'game engineering with Flame.',
      scrollListenable: scrollListenable,
      child: Column(
        children: [
          for (var i = 0; i < jobs.length; i++)
            ScrollReveal(
              scrollListenable: scrollListenable,
              delay: Duration(milliseconds: i * 110),
              child: _TimelineJobCard(
                job: jobs[i],
                last: i == jobs.length - 1,
              ),
            ),
        ],
      ),
    );
  }
}

class _TimelineJobCard extends StatelessWidget {
  const _TimelineJobCard({required this.job, required this.last});

  final Job job;
  final bool last;

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 680;
    final accent = job.isCurrent ? Palette.emerald : Palette.teal;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Timeline spine + glowing node
          SizedBox(
            width: compact ? 28 : 42,
            child: Column(
              children: [
                const SizedBox(height: 22),
                if (job.isCurrent)
                  const PulsingBeacon(color: Palette.emerald, size: 11)
                else
                  Container(
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      color: Palette.bg,
                      shape: BoxShape.circle,
                      border: Border.all(color: Palette.teal, width: 3),
                    ),
                  ),
                if (!last)
                  Expanded(
                    child: Container(
                      width: 2,
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            accent.withValues(alpha: 0.7),
                            Palette.line,
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          // Experience card
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: last ? 0 : 28),
              child: HoverLiftCard(
                accent: accent,
                borderRadius: 22,
                padding: EdgeInsets.all(compact ? 20 : 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 10,
                      runSpacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          job.role,
                          style: AppText.display(compact ? 22 : 26, ls: -0.4),
                        ),
                        if (job.badge != null)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 11, vertical: 5),
                            decoration: BoxDecoration(
                              color: accent.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(
                                color: accent.withValues(alpha: 0.45),
                              ),
                            ),
                            child: Text(
                              job.badge!.toUpperCase(),
                              style: AppText.mono(
                                10.5,
                                color: job.isCurrent
                                    ? Palette.emerald
                                    : Palette.cyan,
                                w: FontWeight.w700,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 14,
                      runSpacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.apartment_rounded,
                                size: 16, color: accent),
                            const SizedBox(width: 6),
                            Text(
                              job.company,
                              style: AppText.ui(16,
                                  color: Palette.cyan, w: FontWeight.w700),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.calendar_today_outlined,
                                size: 14, color: Palette.inkMuted),
                            const SizedBox(width: 6),
                            Text(
                              job.period,
                              style: AppText.mono(12.5, color: Palette.inkSoft),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.place_outlined,
                                size: 15, color: Palette.inkMuted),
                            const SizedBox(width: 4),
                            Text(
                              job.place,
                              style: AppText.body(14, color: Palette.inkMuted),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    for (final point in job.points)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 8, right: 12),
                              child: Container(
                                width: 6,
                                height: 6,
                                decoration: BoxDecoration(
                                  color: accent,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                point,
                                style: AppText.body(15.5),
                              ),
                            ),
                          ],
                        ),
                      ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final tag in job.tags)
                          TagChip(tag, accent: accent, compact: true),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ===========================================================================
// Projects Section (Dynamic Filter Chips + Featured Spotlight + 2x2 Grid)
// ===========================================================================
class ProjectsSection extends StatefulWidget {
  const ProjectsSection({super.key, this.scrollListenable});

  final Listenable? scrollListenable;

  @override
  State<ProjectsSection> createState() => _ProjectsSectionState();
}

class _ProjectsSectionState extends State<ProjectsSection> {
  ProjectFilter _filter = ProjectFilter.all;

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final wide = w >= 860;
    final filtered = projects.where((p) => p.matches(_filter)).toList();

    // When showing all 5 projects on desktop, showcase Babol Bird Shoter full-width
    // on top, leaving 4 cards in a clean balanced 2x2 grid below!
    final showFeaturedBanner =
        wide && _filter == ProjectFilter.all && filtered.length == 5;
    final featured = showFeaturedBanner ? filtered.first : null;
    final gridItems = showFeaturedBanner ? filtered.sublist(1) : filtered;

    final cols = wide ? 2 : 1;
    final rows = <Widget>[];
    for (var i = 0; i < gridItems.length; i += cols) {
      final slice =
          gridItems.sublist(i, math.min(i + cols, gridItems.length));
      final cells = <Widget>[];
      for (var j = 0; j < cols; j++) {
        if (j > 0) cells.add(const SizedBox(width: 24));
        cells.add(
          Expanded(
            child: j < slice.length
                ? ProjectCard(project: slice[j])
                : const SizedBox.shrink(),
          ),
        );
      }
      if (rows.isNotEmpty) rows.add(const SizedBox(height: 24));
      rows.add(
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: cells,
        ),
      );
    }

    return SectionShell(
      eyebrow: '03 / Selected Work',
      title: '5 Published Apps & Games.',
      intro:
          'Every project below is live on Google Play or the Apple App Store. '
          'Filter by platform or category.',
      background: Palette.bgElevated,
      scrollListenable: widget.scrollListenable,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Interactive filter pills
          SelectionContainer.disabled(
            child: Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                for (final f in ProjectFilter.values)
                  _FilterChipPill(
                    label: f.label,
                    selected: _filter == f,
                    onTap: () => setState(() => _filter = f),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 340),
            switchInCurve: Curves.easeOutCubic,
            switchOutCurve: Curves.easeInCubic,
            transitionBuilder: (child, anim) => FadeTransition(
              opacity: anim,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 0.03),
                  end: Offset.zero,
                ).animate(anim),
                child: child,
              ),
            ),
            child: Column(
              key: ValueKey(_filter),
              children: [
                if (featured != null) ...[
                  ProjectCard(project: featured, featuredWide: true),
                  const SizedBox(height: 24),
                ],
                ...rows,
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChipPill extends StatefulWidget {
  const _FilterChipPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  State<_FilterChipPill> createState() => _FilterChipPillState();
}

class _FilterChipPillState extends State<_FilterChipPill> {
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
          onTap: widget.onTap,
          child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
          decoration: BoxDecoration(
            gradient: widget.selected ? Palette.tealGradient : null,
            color: widget.selected
                ? null
                : (_hovered ? Palette.surfaceHover : Palette.surface),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: widget.selected
                  ? Colors.transparent
                  : (_hovered ? Palette.teal : Palette.line),
            ),
            boxShadow: widget.selected
                ? [
                    BoxShadow(
                      color: Palette.teal.withValues(alpha: 0.3),
                      blurRadius: 16,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : null,
          ),
          child: Text(
            widget.label,
            style: AppText.ui(
              13.5,
              color: widget.selected ? Palette.bg : Palette.ink,
              w: widget.selected ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
        ),
      ),
    );
  }
}

class ProjectCard extends StatelessWidget {
  const ProjectCard({
    super.key,
    required this.project,
    this.featuredWide = false,
  });

  final Project project;
  final bool featuredWide;

  @override
  Widget build(BuildContext context) {
    final banner = Container(
      constraints: BoxConstraints(minHeight: featuredWide ? 290 : 186),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: project.gradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: _ProjectArtPainter(
                isGame: project.isGame,
                accent: project.accent,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.28),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.2),
                        ),
                      ),
                      child: Icon(project.icon, color: Colors.white, size: 22),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        alignment: WrapAlignment.end,
                        children: [
                          if (project.featuredBadge != null)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.36),
                                borderRadius: BorderRadius.circular(999),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.28),
                                ),
                              ),
                              child: Text(
                                project.featuredBadge!,
                                style: AppText.mono(
                                  10.5,
                                  color: Colors.white,
                                  w: FontWeight.w700,
                                ),
                              ),
                            ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.16),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              project.isPlayStore ? 'Google Play' : 'App Store',
                              style: AppText.mono(
                                10.5,
                                color: Colors.white,
                                w: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      project.categoryLabel.toUpperCase(),
                      style: AppText.mono(
                        11,
                        color: Colors.white.withValues(alpha: 0.84),
                        ls: 1.4,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      project.name,
                      style: AppText.display(
                        featuredWide ? 34 : 28,
                        color: Colors.white,
                        ls: -0.7,
                        h: 1.05,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      project.tagline,
                      style: AppText.ui(
                        14.5,
                        color: Colors.white.withValues(alpha: 0.9),
                        w: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );

    final body = Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final h in project.highlights)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 7, right: 10),
                    child: Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: project.accent,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  Expanded(
                    child: RichText(
                      text: TextSpan(
                        style: AppText.body(14.8),
                        children: [
                          TextSpan(
                            text: '${h.$1}: ',
                            style: AppText.ui(14.8,
                                color: Palette.ink, w: FontWeight.w700),
                          ),
                          TextSpan(text: h.$2),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final t in project.tags)
                TagChip(t, accent: project.accent, compact: true),
            ],
          ),
          const SizedBox(height: 20),
          SelectionContainer.disabled(
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                for (final link in project.links)
                  OutlinedButton.icon(
                    onPressed: () => openLink(link.url),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 18, vertical: 13),
                      foregroundColor: Palette.ink,
                      side: BorderSide(
                        color: project.accent.withValues(alpha: 0.55),
                      ),
                    ),
                    icon: Icon(
                      project.isPlayStore
                          ? Icons.shop_rounded
                          : Icons.apple_rounded,
                      size: 18,
                      color: project.accent,
                    ),
                    label: Text('View on ${link.label}'),
                  ),
              ],
            ),
          ),
        ],
      ),
    );

    return HoverLiftCard(
      accent: project.accent,
      borderRadius: 22,
      child: featuredWide
          ? IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(flex: 5, child: banner),
                  Expanded(flex: 6, child: body),
                ],
              ),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [banner, body],
            ),
    );
  }
}

class _ProjectArtPainter extends CustomPainter {
  _ProjectArtPainter({required this.isGame, required this.accent});

  final bool isGame;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = Paint()
      ..color = Colors.white.withValues(alpha: 0.14)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;
    final fill = Paint()..color = Colors.white.withValues(alpha: 0.09);

    if (isGame) {
      // Bubble-shooter geometric motifs
      canvas.drawCircle(
          Offset(size.width * 0.84, size.height * 0.25), 54, fill);
      canvas.drawCircle(
          Offset(size.width * 0.84, size.height * 0.25), 54, stroke);
      canvas.drawCircle(
          Offset(size.width * 0.72, size.height * 0.62), 30, fill);
      canvas.drawCircle(
          Offset(size.width * 0.92, size.height * 0.72), 20, stroke);
      canvas.drawCircle(
          Offset(size.width * 0.63, size.height * 0.28), 16, stroke);
    } else {
      // Clean concentric architectural arcs
      final origin = Offset(size.width * 0.92, size.height * 0.18);
      for (final r in [46.0, 84.0, 122.0]) {
        canvas.drawCircle(origin, r, stroke);
      }
      canvas.drawCircle(origin, 26, fill);
    }
  }

  @override
  bool shouldRepaint(_ProjectArtPainter old) =>
      old.isGame != isGame || old.accent != accent;
}

// ===========================================================================
// Open-Source Packages Section (pub.dev + GitHub + Interactive Install Bar)
// ===========================================================================
class PackagesSection extends StatelessWidget {
  const PackagesSection({super.key, this.scrollListenable});

  final Listenable? scrollListenable;

  @override
  Widget build(BuildContext context) {
    return SectionShell(
      eyebrow: '04 / Open-Source Packages',
      title: 'Published on pub.dev.',
      intro:
          'Open-source Dart & Flutter tooling engineered for resilient '
          'real-time communication, clean architecture, and developer '
          'observability.',
      scrollListenable: scrollListenable,
      child: Column(
        children: [
          for (var i = 0; i < packages.length; i++)
            ScrollReveal(
              scrollListenable: scrollListenable,
              delay: Duration(milliseconds: i * 100),
              child: Padding(
                padding:
                    EdgeInsets.only(bottom: i == packages.length - 1 ? 0 : 24),
                child: _PackageShowcaseCard(pkg: packages[i]),
              ),
            ),
        ],
      ),
    );
  }
}

class _PackageShowcaseCard extends StatelessWidget {
  const _PackageShowcaseCard({required this.pkg});

  final PublishedPackage pkg;

  void _copyInstall(BuildContext context) {
    Clipboard.setData(ClipboardData(text: pkg.installCommand));
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        width: 310,
        backgroundColor: Palette.surfaceHover,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: pkg.accent.withValues(alpha: 0.6)),
        ),
        content: Row(
          children: [
            const Icon(Icons.check_circle_rounded,
                color: Palette.emerald, size: 18),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Copied pub add command',
                style: AppText.ui(13.5, color: Palette.ink),
              ),
            ),
          ],
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 900;

    final visualBanner = Container(
      constraints: BoxConstraints(minHeight: wide ? 340 : 210),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF171A3E),
            Color(0xFF2E2A72),
            Color(0xFF0E4D64),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: RealtimeSignalCanvas(accent: pkg.accent),
          ),
          Padding(
            padding: const EdgeInsets.all(26),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 11, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.34),
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(
                          color: Palette.cyan.withValues(alpha: 0.45),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const PulsingBeacon(color: Palette.emerald, size: 6.5),
                          const SizedBox(width: 7),
                          Text(
                            'PUB.DEV · ${pkg.version.toUpperCase()}',
                            style: AppText.mono(
                              11,
                              color: Colors.white,
                              w: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        '${pkg.license} LICENSE',
                        style: AppText.mono(
                          10.5,
                          color: Colors.white,
                          w: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'FLUTTER & DART PACKAGE',
                      style: AppText.mono(
                        11,
                        color: Colors.white.withValues(alpha: 0.78),
                        ls: 1.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      pkg.name,
                      style: AppText.mono(
                        wide ? 23 : 18,
                        color: Colors.white,
                        w: FontWeight.w700,
                        ls: -0.3,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      pkg.subtitle,
                      style: AppText.ui(
                        14.5,
                        color: Colors.white.withValues(alpha: 0.88),
                        w: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      'MONOREPO SUITE (4 PACKAGES)',
                      style: AppText.mono(
                        10,
                        color: Palette.cyan.withValues(alpha: 0.9),
                        ls: 1.4,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final mod in pkg.monorepoModules)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.32),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.2),
                              ),
                            ),
                            child: Text(
                              mod,
                              style: AppText.mono(11.5, color: Colors.white),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );

    final detailsPane = Padding(
      padding: EdgeInsets.all(wide ? 28 : 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Interactive copyable pub add terminal bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: Palette.bg,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: pkg.accent.withValues(alpha: 0.4)),
            ),
            child: Row(
              children: [
                Text('\$ ', style: AppText.mono(13, color: Palette.emerald)),
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Text(
                      pkg.installCommand,
                      style: AppText.mono(13, color: Palette.ink),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                SelectionContainer.disabled(
                  child: IconButton(
                    tooltip: 'Copy install command',
                    visualDensity: VisualDensity.compact,
                    onPressed: () => _copyInstall(context),
                    icon: Icon(Icons.copy_rounded, size: 17, color: pkg.accent),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          for (final h in pkg.highlights)
            Padding(
              padding: const EdgeInsets.only(bottom: 13),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 7, right: 10),
                    child: Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: pkg.accent,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  Expanded(
                    child: RichText(
                      text: TextSpan(
                        style: AppText.body(14.8),
                        children: [
                          TextSpan(
                            text: '${h.$1}: ',
                            style: AppText.ui(14.8,
                                color: Palette.ink, w: FontWeight.w700),
                          ),
                          TextSpan(text: h.$2),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final tag in pkg.tags)
                TagChip(tag, accent: pkg.accent, compact: true),
            ],
          ),
          const SizedBox(height: 22),
          SelectionContainer.disabled(
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                GradientCtaButton(
                  label: 'View on pub.dev',
                  icon: Icons.inventory_2_rounded,
                  onPressed: () => openLink(pkg.pubDevUrl),
                ),
                OutlinedButton.icon(
                  onPressed: () => openLink(pkg.githubUrl),
                  style: OutlinedButton.styleFrom(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
                    foregroundColor: Palette.ink,
                    side: BorderSide(color: pkg.accent.withValues(alpha: 0.55)),
                  ),
                  icon: Icon(Icons.code_rounded, size: 18, color: pkg.accent),
                  label: const Text('GitHub Repo'),
                ),
              ],
            ),
          ),
        ],
      ),
    );

    return HoverLiftCard(
      accent: pkg.accent,
      borderRadius: 24,
      child: wide
          ? IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(flex: 5, child: visualBanner),
                  Expanded(flex: 6, child: detailsPane),
                ],
              ),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [visualBanner, detailsPane],
            ),
    );
  }
}

// ===========================================================================
// Skills Section (Infinite Animated Marquee + 5 Categorized Bento Cards)
// ===========================================================================
class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key, this.scrollListenable});

  final Listenable? scrollListenable;

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final cols = w >= 980 ? 3 : (w >= 640 ? 2 : 1);
    const gap = 20.0;

    return SectionShell(
      eyebrow: '05 / Tech & Skills',
      title: 'Tools, Frameworks & Craft.',
      intro:
          'Hover the live ribbon to pause, or explore my full technical stack '
          'across mobile apps, 2D games, open-source packages, APIs, and team '
          'delivery.',
      background: Palette.bgElevated,
      scrollListenable: scrollListenable,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const InfiniteMarquee(items: marqueeSkills),
          const SizedBox(height: 36),
          LayoutBuilder(
            builder: (context, constraints) {
              final itemWidth =
                  (constraints.maxWidth - gap * (cols - 1)) / cols;
              return Wrap(
                spacing: gap,
                runSpacing: gap,
                children: [
                  for (var i = 0; i < skillGroups.length; i++)
                    SizedBox(
                      width: itemWidth,
                      child: ScrollReveal(
                        scrollListenable: scrollListenable,
                        delay: Duration(milliseconds: i * 80),
                        child: _SkillGroupCard(group: skillGroups[i]),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _SkillGroupCard extends StatelessWidget {
  const _SkillGroupCard({required this.group});

  final SkillGroup group;

  @override
  Widget build(BuildContext context) {
    return HoverLiftCard(
      accent: group.accent,
      borderRadius: 20,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: group.accent.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: group.accent.withValues(alpha: 0.35),
                  ),
                ),
                child: Icon(group.icon, size: 20, color: group.accent),
              ),
              const Spacer(),
              Text(
                '${group.items.length} SKILLS',
                style: AppText.mono(11, color: Palette.inkMuted),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            group.title,
            style: AppText.display(21, ls: -0.3),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final item in group.items)
                TagChip(item, accent: group.accent),
            ],
          ),
        ],
      ),
    );
  }
}

// ===========================================================================
// Education & Certificates Section
// ===========================================================================
class EducationSection extends StatelessWidget {
  const EducationSection({super.key, this.scrollListenable});

  final Listenable? scrollListenable;

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final cols = w >= 920 ? 3 : 1;
    const gap = 20.0;

    return SectionShell(
      eyebrow: '06 / Education & Certificates',
      title: 'Academic Foundation & Certification.',
      scrollListenable: scrollListenable,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final itemWidth = (constraints.maxWidth - gap * (cols - 1)) / cols;
          return Wrap(
            spacing: gap,
            runSpacing: gap,
            children: [
              for (var i = 0; i < education.length; i++)
                SizedBox(
                  width: itemWidth,
                  child: ScrollReveal(
                    scrollListenable: scrollListenable,
                    delay: Duration(milliseconds: i * 90),
                    child: _EducationCard(item: education[i]),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _EducationCard extends StatelessWidget {
  const _EducationCard({required this.item});

  final EducationItem item;

  @override
  Widget build(BuildContext context) {
    final isCert = item.linkUrl != null;
    final accent = isCert ? Palette.amber : Palette.teal;

    return HoverLiftCard(
      accent: accent,
      borderRadius: 20,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(item.icon, size: 22, color: accent),
              ),
              const Spacer(),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Palette.bg,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: Palette.line),
                ),
                child: Text(
                  item.period,
                  style: AppText.mono(11, color: Palette.inkSoft),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            item.kind.toUpperCase(),
            style: AppText.mono(11, color: accent, ls: 1.4),
          ),
          const SizedBox(height: 6),
          Text(
            item.title,
            style: AppText.display(20, ls: -0.3, h: 1.18),
          ),
          const SizedBox(height: 6),
          Text(
            item.place,
            style: AppText.body(15),
          ),
          if (item.linkUrl != null) ...[
            const SizedBox(height: 18),
            SelectionContainer.disabled(
              child: OutlinedButton.icon(
                onPressed: () => openLink(item.linkUrl!),
                style: OutlinedButton.styleFrom(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  foregroundColor: Palette.amberLight,
                  side: BorderSide(color: Palette.amber.withValues(alpha: 0.5)),
                ),
                icon: const Icon(Icons.open_in_new_rounded, size: 17),
                label: Text(item.linkLabel ?? 'View'),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ===========================================================================
// Contact + Footer Section (with One-Click Copy Feedback)
// ===========================================================================
class ContactSection extends StatelessWidget {
  const ContactSection({super.key, this.scrollListenable});

  final Listenable? scrollListenable;

  void _copy(BuildContext context, String label, String value) {
    Clipboard.setData(ClipboardData(text: value));
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        width: 280,
        backgroundColor: Palette.surfaceHover,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: Palette.teal.withValues(alpha: 0.55)),
        ),
        content: Row(
          children: [
            const Icon(Icons.check_circle_rounded,
                color: Palette.emerald, size: 18),
            const SizedBox(width: 10),
            Text(
              '$label copied to clipboard',
              style: AppText.ui(13.5, color: Palette.ink),
            ),
          ],
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final wide = w >= 860;
    const gap = 16.0;

    return SectionShell(
      eyebrow: '07 / Contact',
      title: 'Let\'s Build Your Next Mobile App.',
      intro:
          'Open to impactful Flutter & Flame opportunities, product builds, '
          'and remote collaborations. Reach out directly below.',
      background: Palette.bgElevated,
      scrollListenable: scrollListenable,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Highlight CTA banner
          ScrollReveal(
            scrollListenable: scrollListenable,
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(wide ? 36 : 24),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: LinearGradient(
                  colors: [
                    Palette.tealSoft,
                    Palette.surface,
                    Palette.amberSoft.withValues(alpha: 0.65),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                border: Border.all(color: Palette.lineStrong),
              ),
              child: Wrap(
                spacing: 24,
                runSpacing: 20,
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 520),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const PulsingBeacon(
                                color: Palette.emerald, size: 7.5),
                            const SizedBox(width: 8),
                            Flexible(
                              child: Text(
                                'AVAILABLE FOR CONVERSATIONS',
                                style:
                                    AppText.mono(11.5, color: Palette.emerald),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Have an app or game idea? Let\'s talk.',
                          style: AppText.display(wide ? 30 : 24, ls: -0.5),
                        ),
                      ],
                    ),
                  ),
                  SelectionContainer.disabled(
                    child: Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        GradientCtaButton(
                          label: 'Email Me',
                          icon: Icons.send_rounded,
                          gradient: Palette.amberGradient,
                          onPressed: () => openLink('mailto:$email'),
                        ),
                        OutlinedButton.icon(
                          onPressed: downloadCv,
                          icon: const Icon(Icons.download_rounded, size: 18),
                          label: const Text('Download CV'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 28),
          // Contact cards grid
          LayoutBuilder(
            builder: (context, constraints) {
              final cols = w >= 860 ? 2 : 1;
              final itemWidth =
                  (constraints.maxWidth - gap * (cols - 1)) / cols;
              return Wrap(
                spacing: gap,
                runSpacing: gap,
                children: [
                  SizedBox(
                    width: itemWidth,
                    child: _ContactCard(
                      icon: Icons.mail_outline_rounded,
                      label: 'Email',
                      value: email,
                      accent: Palette.amber,
                      onTap: () => openLink('mailto:$email'),
                      onCopy: () => _copy(context, 'Email', email),
                    ),
                  ),
                  SizedBox(
                    width: itemWidth,
                    child: _ContactCard(
                      icon: Icons.phone_outlined,
                      label: 'Phone',
                      value: phoneDisplay,
                      accent: Palette.teal,
                      onTap: () => openLink(phoneLink),
                      onCopy: () => _copy(context, 'Phone', phoneDisplay),
                    ),
                  ),
                  SizedBox(
                    width: itemWidth,
                    child: _ContactCard(
                      icon: Icons.work_outline_rounded,
                      label: 'LinkedIn',
                      value: linkedinDisplay,
                      accent: Palette.cyan,
                      onTap: () => openLink(linkedinUrl),
                    ),
                  ),
                  SizedBox(
                    width: itemWidth,
                    child: _ContactCard(
                      icon: Icons.code_rounded,
                      label: 'GitHub',
                      value: githubDisplay,
                      accent: Palette.emerald,
                      onTap: () => openLink(githubUrl),
                    ),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 64),
          Container(
            padding: const EdgeInsets.only(top: 28),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: Palette.line)),
            ),
            child: Wrap(
              spacing: 16,
              runSpacing: 12,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  '© ${DateTime.now().year} $siteName · $addressDisplay',
                  style: AppText.ui(13.5,
                      color: Palette.inkMuted, w: FontWeight.w500),
                ),
                Text(
                  'Crafted with Flutter & custom animations',
                  style: AppText.mono(12, color: Palette.inkMuted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactCard extends StatelessWidget {
  const _ContactCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.accent,
    required this.onTap,
    this.onCopy,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color accent;
  final VoidCallback onTap;
  final VoidCallback? onCopy;

  @override
  Widget build(BuildContext context) {
    return HoverLiftCard(
      accent: accent,
      borderRadius: 18,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      onTap: onTap,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: accent, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label.toUpperCase(),
                  style: AppText.mono(11, color: Palette.inkMuted, ls: 1.2),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  style: AppText.ui(15.5, color: Palette.ink, w: FontWeight.w600),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          if (onCopy != null)
            IconButton(
              tooltip: 'Copy $label',
              onPressed: onCopy,
              icon: const Icon(Icons.copy_rounded,
                  size: 18, color: Palette.inkSoft),
            )
          else
            const Icon(Icons.north_east_rounded,
                size: 18, color: Palette.inkSoft),
        ],
      ),
    );
  }
}
