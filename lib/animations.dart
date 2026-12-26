import 'dart:async';
import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart';

import 'theme.dart';

// ===========================================================================
// 1. Opening Animated Experience Intro ("2+ Years Experience" right on enter)
// ===========================================================================
class ExperienceIntroOverlay extends StatefulWidget {
  const ExperienceIntroOverlay({
    super.key,
    required this.onFinished,
  });

  final VoidCallback onFinished;

  @override
  State<ExperienceIntroOverlay> createState() => _ExperienceIntroOverlayState();
}

class _ExperienceIntroOverlayState extends State<ExperienceIntroOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  bool _dismissed = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2250),
    );
    _ctrl.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _finish();
      }
    });
    _ctrl.forward();
  }

  void _finish() {
    if (_dismissed) return;
    _dismissed = true;
    widget.onFinished();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.of(context).disableAnimations) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _finish());
      return const SizedBox.shrink();
    }

    final size = MediaQuery.sizeOf(context);
    final compact = size.width < 600;

    return AnimatedBuilder(
      animation: _ctrl,
      builder: (context, _) {
        final t = _ctrl.value;

        // Ring sweep & number count (0.0 -> 0.45)
        final ringT = const Interval(0.0, 0.48, curve: Curves.easeOutCubic)
            .transform(t);
        final countT =
            const Interval(0.05, 0.44, curve: Curves.easeOutExpo).transform(t);

        // Text & pill reveals (0.18 -> 0.56)
        final textT =
            const Interval(0.18, 0.50, curve: Curves.easeOutCubic).transform(t);
        final pillT =
            const Interval(0.32, 0.62, curve: Curves.easeOutCubic).transform(t);

        // Exit curtain slide + fade (0.76 -> 1.0)
        final exitT =
            const Interval(0.76, 1.0, curve: Curves.easeInOutCubic).transform(t);

        final numberDisplay = (countT * 2.0).clamp(0.0, 2.0);
        final displayVal = numberDisplay >= 1.95
            ? '2+'
            : numberDisplay.toStringAsFixed(1);

        return IgnorePointer(
          ignoring: exitT > 0.4,
          child: Opacity(
            opacity: (1.0 - exitT).clamp(0.0, 1.0),
            child: Transform.translate(
              offset: Offset(0, -size.height * 0.14 * exitT),
              child: Transform.scale(
                scale: 1.0 + (0.03 * exitT),
                child: Container(
                  width: double.infinity,
                  height: double.infinity,
                  decoration: const BoxDecoration(
                    color: Palette.bg,
                  ),
                  child: Stack(
                    children: [
                      // Radial glowing spotlight
                      Positioned.fill(
                        child: CustomPaint(
                          painter: _IntroGlowPainter(progress: ringT),
                        ),
                      ),
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // Animated orbital ring with 2+ counter
                              SizedBox(
                                width: compact ? 186 : 228,
                                height: compact ? 186 : 228,
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    CustomPaint(
                                      size: Size.square(compact ? 186 : 228),
                                      painter: _OrbitalRingPainter(
                                        progress: ringT,
                                      ),
                                    ),
                                    Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        GradientText(
                                          displayVal,
                                          gradient: Palette.heroGradient,
                                          style: AppText.display(
                                            compact ? 64 : 80,
                                            h: 0.95,
                                            ls: -3,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          'YEARS',
                                          style: AppText.mono(
                                            compact ? 12 : 13,
                                            color: Palette.amberLight,
                                            w: FontWeight.w700,
                                            ls: 3.2,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 28),
                              Opacity(
                                opacity: textT,
                                child: Transform.translate(
                                  offset: Offset(0, 18 * (1 - textT)),
                                  child: Column(
                                    children: [
                                      Text(
                                        'EXPERIENCE IN FLUTTER & FLAME',
                                        textAlign: TextAlign.center,
                                        style: AppText.mono(
                                          compact ? 11.5 : 13,
                                          color: Palette.cyan,
                                          w: FontWeight.w600,
                                          ls: 2.2,
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      Text(
                                        'Sharif Shahriar Hossain',
                                        textAlign: TextAlign.center,
                                        style: AppText.display(
                                          compact ? 30 : 42,
                                          ls: -1.0,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(height: 22),
                              Opacity(
                                opacity: pillT,
                                child: Transform.translate(
                                  offset: Offset(0, 14 * (1 - pillT)),
                                  child: Wrap(
                                    alignment: WrapAlignment.center,
                                    spacing: 10,
                                    runSpacing: 10,
                                    children: const [
                                      _IntroPill(
                                        icon: Icons.phone_android_rounded,
                                        label: '5 Live Apps',
                                        color: Palette.teal,
                                      ),
                                      _IntroPill(
                                        icon: Icons.inventory_2_rounded,
                                        label: '1 pub.dev Package',
                                        color: Color(0xFF818CF8),
                                      ),
                                      _IntroPill(
                                        icon: Icons.sports_esports_rounded,
                                        label: 'Flame 2D Games',
                                        color: Palette.amber,
                                      ),
                                      _IntroPill(
                                        icon: Icons.public_rounded,
                                        label: 'Android & iOS',
                                        color: Palette.cyan,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      // Skip button for instant access
                      Positioned(
                        right: 24,
                        bottom: 24,
                        child: SafeArea(
                          child: TextButton.icon(
                            onPressed: _finish,
                            style: TextButton.styleFrom(
                              foregroundColor: Palette.inkSoft,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 10),
                            ),
                            icon: const Icon(Icons.skip_next_rounded, size: 18),
                            label: Text(
                              'Skip intro',
                              style: AppText.mono(12, color: Palette.inkSoft),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _IntroPill extends StatelessWidget {
  const _IntroPill({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: color),
          const SizedBox(width: 7),
          Text(
            label,
            style: AppText.ui(13, color: Palette.ink, w: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _IntroGlowPainter extends CustomPainter {
  _IntroGlowPainter({required this.progress});

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.44);
    final radius = math.max(size.width, size.height) * (0.28 + 0.18 * progress);
    final paint = Paint()
      ..shader = RadialGradient(
        colors: [
          Palette.teal.withValues(alpha: 0.22 * progress),
          Palette.amber.withValues(alpha: 0.08 * progress),
          Colors.transparent,
        ],
        stops: const [0.0, 0.45, 1.0],
      ).createShader(Rect.fromCircle(center: center, radius: radius));
    canvas.drawCircle(center, radius, paint);
  }

  @override
  bool shouldRepaint(_IntroGlowPainter old) => old.progress != progress;
}

class _OrbitalRingPainter extends CustomPainter {
  _OrbitalRingPainter({required this.progress});

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2 - 8;
    final rect = Rect.fromCircle(center: center, radius: radius);

    // Subtle track
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = Palette.line
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );

    // Inner dashed halo
    canvas.drawCircle(
      center,
      radius - 14,
      Paint()
        ..color = Palette.teal.withValues(alpha: 0.16)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2,
    );

    // Sweeping glowing gradient arc
    final sweep = math.pi * 2 * progress;
    if (sweep > 0.01) {
      final arcPaint = Paint()
        ..shader = const SweepGradient(
          startAngle: -math.pi / 2,
          endAngle: math.pi * 1.5,
          colors: [
            Palette.teal,
            Palette.cyan,
            Palette.amberLight,
            Palette.teal,
          ],
        ).createShader(rect)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4.5
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(rect, -math.pi / 2, sweep, false, arcPaint);

      // Leading glowing orb
      final angle = -math.pi / 2 + sweep;
      final tip = Offset(
        center.dx + radius * math.cos(angle),
        center.dy + radius * math.sin(angle),
      );
      canvas.drawCircle(
        tip,
        9,
        Paint()
          ..color = Palette.amberLight.withValues(alpha: 0.35)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
      );
      canvas.drawCircle(tip, 4.5, Paint()..color = Palette.amberLight);
    }
  }

  @override
  bool shouldRepaint(_OrbitalRingPainter old) => old.progress != progress;
}

// ===========================================================================
// 2. Ambient Drifting Aurora + Blueprint Dot Grid Background
// ===========================================================================
class AmbientMeshBackground extends StatefulWidget {
  const AmbientMeshBackground({
    super.key,
    required this.scrollOffset,
  });

  final ValueNotifier<double> scrollOffset;

  @override
  State<AmbientMeshBackground> createState() => _AmbientMeshBackgroundState();
}

class _AmbientMeshBackgroundState extends State<AmbientMeshBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 22),
    )..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final disabled = MediaQuery.of(context).disableAnimations;
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: Listenable.merge([_ctrl, widget.scrollOffset]),
        builder: (context, _) {
          return CustomPaint(
            painter: _AmbientPainter(
              phase: disabled ? 0 : _ctrl.value * math.pi * 2,
              scroll: widget.scrollOffset.value,
            ),
            size: Size.infinite,
          );
        },
      ),
    );
  }
}

class _AmbientPainter extends CustomPainter {
  _AmbientPainter({required this.phase, required this.scroll});

  final double phase;
  final double scroll;

  @override
  void paint(Canvas canvas, Size size) {
    // 1. Subtle drifting aurora orbs
    void drawOrb(Offset center, double radius, Color color, double alpha) {
      final paint = Paint()
        ..shader = RadialGradient(
          colors: [
            color.withValues(alpha: alpha),
            Colors.transparent,
          ],
        ).createShader(Rect.fromCircle(center: center, radius: radius));
      canvas.drawCircle(center, radius, paint);
    }

    final parallax = (scroll * 0.08) % 240;
    drawOrb(
      Offset(
        size.width * 0.16 + math.sin(phase) * 48,
        size.height * 0.18 + math.cos(phase * 0.8) * 32 - parallax * 0.4,
      ),
      math.max(size.width * 0.34, 280),
      Palette.teal,
      0.13,
    );
    drawOrb(
      Offset(
        size.width * 0.84 + math.cos(phase * 0.9) * 52,
        size.height * 0.30 + math.sin(phase * 0.7) * 38,
      ),
      math.max(size.width * 0.30, 250),
      Palette.cyan,
      0.09,
    );
    drawOrb(
      Offset(
        size.width * 0.56 + math.sin(phase * 0.6) * 40,
        size.height * 0.76 + math.cos(phase) * 28,
      ),
      math.max(size.width * 0.28, 220),
      Palette.amber,
      0.06,
    );

    // 2. Subtle architectural dot grid
    const spacing = 44.0;
    final yShift = -(scroll * 0.12) % spacing;
    final dotPaint = Paint()..color = Palette.inkMuted.withValues(alpha: 0.14);
    for (double x = 22; x < size.width; x += spacing) {
      for (double y = yShift; y < size.height; y += spacing) {
        if (y >= 0) {
          canvas.drawCircle(Offset(x, y), 1.0, dotPaint);
        }
      }
    }
  }

  @override
  bool shouldRepaint(_AmbientPainter old) =>
      old.phase != phase || (old.scroll - scroll).abs() > 0.5;
}

// ===========================================================================
// 3. Scroll-Triggered Viewport Reveal Animation
// ===========================================================================
class ScrollReveal extends StatefulWidget {
  const ScrollReveal({
    super.key,
    required this.child,
    this.scrollListenable,
    this.delay = Duration.zero,
    this.offsetY = 28,
    this.duration = const Duration(milliseconds: 620),
  });

  final Widget child;
  final Listenable? scrollListenable;
  final Duration delay;
  final double offsetY;
  final Duration duration;

  @override
  State<ScrollReveal> createState() => _ScrollRevealState();
}

class _ScrollRevealState extends State<ScrollReveal>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _curved;
  Timer? _delayTimer;
  bool _revealed = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: widget.duration);
    _curved = CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic);
    widget.scrollListenable?.addListener(_checkVisibility);
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkVisibility());
  }

  @override
  void didUpdateWidget(covariant ScrollReveal oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.scrollListenable != widget.scrollListenable) {
      oldWidget.scrollListenable?.removeListener(_checkVisibility);
      widget.scrollListenable?.addListener(_checkVisibility);
    }
  }

  @override
  void dispose() {
    _delayTimer?.cancel();
    widget.scrollListenable?.removeListener(_checkVisibility);
    _ctrl.dispose();
    super.dispose();
  }

  void _checkVisibility() {
    if (_revealed || !mounted) return;
    final render = context.findRenderObject();
    if (render is! RenderBox || !render.hasSize) return;
    final pos = render.localToGlobal(Offset.zero);
    final viewportHeight = MediaQuery.sizeOf(context).height;

    if (pos.dy < viewportHeight * 0.94) {
      _reveal();
    }
  }

  void _reveal() {
    if (_revealed) return;
    _revealed = true;
    widget.scrollListenable?.removeListener(_checkVisibility);
    if (widget.delay == Duration.zero) {
      if (mounted) _ctrl.forward();
    } else {
      _delayTimer = Timer(widget.delay, () {
        if (mounted) _ctrl.forward();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.of(context).disableAnimations) return widget.child;
    return AnimatedBuilder(
      animation: _curved,
      child: widget.child,
      builder: (context, child) {
        final v = _curved.value;
        return Opacity(
          opacity: v.clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset(0, widget.offsetY * (1 - v)),
            child: Transform.scale(
              scale: 0.97 + 0.03 * v,
              child: child,
            ),
          ),
        );
      },
    );
  }
}

// ===========================================================================
// 4. Animated Odometer Count-Up Number
// ===========================================================================
class CountUpNumber extends StatefulWidget {
  const CountUpNumber({
    super.key,
    required this.target,
    this.suffix = '',
    required this.style,
    this.duration = const Duration(milliseconds: 1400),
    this.delay = Duration.zero,
    this.active = true,
  });

  final int target;
  final String suffix;
  final TextStyle style;
  final Duration duration;
  final Duration delay;
  final bool active;

  @override
  State<CountUpNumber> createState() => _CountUpNumberState();
}

class _CountUpNumberState extends State<CountUpNumber>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _anim;
  Timer? _delayTimer;
  bool _started = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: widget.duration);
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOutExpo);
    if (widget.active) _trigger();
  }

  @override
  void didUpdateWidget(covariant CountUpNumber oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.active && !_started) _trigger();
  }

  void _trigger() {
    if (_started) return;
    _started = true;
    if (widget.delay == Duration.zero) {
      if (mounted) _ctrl.forward();
    } else {
      _delayTimer = Timer(widget.delay, () {
        if (mounted) _ctrl.forward();
      });
    }
  }

  @override
  void dispose() {
    _delayTimer?.cancel();
    _ctrl.dispose();
    super.dispose();
  }

  String _format(int value) {
    final s = value.toString();
    if (s.length <= 3) return s;
    final buf = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      final remaining = s.length - i;
      if (i > 0 && remaining % 3 == 0) buf.write(',');
      buf.write(s[i]);
    }
    return buf.toString();
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.of(context).disableAnimations) {
      return Text('${_format(widget.target)}${widget.suffix}',
          style: widget.style);
    }
    return AnimatedBuilder(
      animation: _anim,
      builder: (context, _) {
        final current = (_anim.value * widget.target).round();
        return Text('${_format(current)}${widget.suffix}', style: widget.style);
      },
    );
  }
}

// ===========================================================================
// 5. Dynamic Typewriter Role Ticker
// ===========================================================================
class RoleTypewriter extends StatefulWidget {
  const RoleTypewriter({
    super.key,
    required this.items,
    required this.style,
  });

  final List<String> items;
  final TextStyle style;

  @override
  State<RoleTypewriter> createState() => _RoleTypewriterState();
}

class _RoleTypewriterState extends State<RoleTypewriter>
    with SingleTickerProviderStateMixin {
  late final AnimationController _cursorCtrl;
  Timer? _timer;
  int _index = 0;
  int _charCount = 0;
  bool _deleting = false;

  @override
  void initState() {
    super.initState();
    _cursorCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 520),
    )..repeat(reverse: true);
    _scheduleNext(const Duration(milliseconds: 55));
  }

  void _scheduleNext(Duration delay) {
    _timer?.cancel();
    _timer = Timer(delay, _step);
  }

  void _step() {
    if (!mounted) return;
    final word = widget.items[_index];
    if (!_deleting) {
      if (_charCount < word.length) {
        setState(() => _charCount++);
        _scheduleNext(const Duration(milliseconds: 55));
      } else {
        _deleting = true;
        _scheduleNext(const Duration(milliseconds: 1900));
      }
    } else {
      if (_charCount > 0) {
        setState(() => _charCount--);
        _scheduleNext(const Duration(milliseconds: 28));
      } else {
        _deleting = false;
        _index = (_index + 1) % widget.items.length;
        _scheduleNext(const Duration(milliseconds: 280));
      }
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _cursorCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.of(context).disableAnimations) {
      return Text(widget.items.first, style: widget.style);
    }
    final word = widget.items[_index];
    final shown = word.substring(0, _charCount.clamp(0, word.length));
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: Text(shown, style: widget.style),
        ),
        AnimatedBuilder(
          animation: _cursorCtrl,
          builder: (context, _) {
            return Opacity(
              opacity: _cursorCtrl.value > 0.45 ? 1.0 : 0.0,
              child: Container(
                margin: const EdgeInsets.only(left: 3),
                width: 2.5,
                height: (widget.style.fontSize ?? 20) * 1.05,
                decoration: BoxDecoration(
                  color: Palette.amberLight,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

// ===========================================================================
// 6. Interactive 3D Perspective Tilt + Gentle Floating Motion
// ===========================================================================
class Interactive3DTilt extends StatefulWidget {
  const Interactive3DTilt({
    super.key,
    required this.child,
    this.maxTilt = 0.11,
    this.floatAmplitude = 9.0,
  });

  final Widget child;
  final double maxTilt;
  final double floatAmplitude;

  @override
  State<Interactive3DTilt> createState() => _Interactive3DTiltState();
}

class _Interactive3DTiltState extends State<Interactive3DTilt>
    with SingleTickerProviderStateMixin {
  late final AnimationController _floatCtrl;
  Offset _pointer = Offset.zero;
  bool _hovering = false;

  @override
  void initState() {
    super.initState();
    _floatCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4200),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _floatCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final disabled = MediaQuery.of(context).disableAnimations;
    return LayoutBuilder(
      builder: (context, constraints) {
        return MouseRegion(
          onEnter: (_) => setState(() => _hovering = true),
          onExit: (_) => setState(() {
            _hovering = false;
            _pointer = Offset.zero;
          }),
          onHover: (e) {
            final box = context.findRenderObject();
            if (box is! RenderBox || !box.hasSize) return;
            final nx = (e.localPosition.dx / box.size.width) * 2 - 1;
            final ny = (e.localPosition.dy / box.size.height) * 2 - 1;
            setState(() {
              _pointer = Offset(nx.clamp(-1.0, 1.0), ny.clamp(-1.0, 1.0));
            });
          },
          child: AnimatedBuilder(
            animation: _floatCtrl,
            child: widget.child,
            builder: (context, child) {
              final bob = disabled
                  ? 0.0
                  : math.sin(_floatCtrl.value * math.pi * 2) *
                      widget.floatAmplitude;
              final rx = disabled ? 0.0 : -_pointer.dy * widget.maxTilt;
              final ry = disabled ? 0.0 : _pointer.dx * widget.maxTilt;
              final matrix = Matrix4.identity()
                ..setEntry(3, 2, 0.0011)
                ..rotateX(rx)
                ..rotateY(ry);

              return AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                curve: Curves.easeOutCubic,
                transformAlignment: Alignment.center,
                transform: matrix
                  ..translateByDouble(
                    0.0,
                    bob + (_hovering ? -4.0 : 0.0),
                    0.0,
                    1.0,
                  ),
                child: child,
              );
            },
          ),
        );
      },
    );
  }
}

// ===========================================================================
// 7. Hover-Elevated Glass Card with Accent Glow
// ===========================================================================
class HoverLiftCard extends StatefulWidget {
  const HoverLiftCard({
    super.key,
    required this.child,
    this.accent = Palette.teal,
    this.borderRadius = 22,
    this.padding = EdgeInsets.zero,
    this.onTap,
  });

  final Widget child;
  final Color accent;
  final double borderRadius;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  @override
  State<HoverLiftCard> createState() => _HoverLiftCardState();
}

class _HoverLiftCardState extends State<HoverLiftCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final card = MouseRegion(
      cursor: widget.onTap != null
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        transform: Matrix4.translationValues(0, _hovered ? -5 : 0, 0),
        padding: widget.padding,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: _hovered ? Palette.surfaceHover : Palette.surface,
          borderRadius: BorderRadius.circular(widget.borderRadius),
          border: Border.all(
            color: _hovered
                ? widget.accent.withValues(alpha: 0.6)
                : Palette.line,
            width: 1.2,
          ),
          boxShadow: [
            BoxShadow(
              color: _hovered
                  ? widget.accent.withValues(alpha: 0.16)
                  : Colors.black.withValues(alpha: 0.24),
              blurRadius: _hovered ? 32 : 14,
              offset: Offset(0, _hovered ? 14 : 6),
            ),
          ],
        ),
        child: widget.child,
      ),
    );

    if (widget.onTap == null) return card;
    return SelectionContainer.disabled(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onTap,
        child: card,
      ),
    );
  }
}

// ===========================================================================
// 8. Pulsing Live Status Beacon
// ===========================================================================
class PulsingBeacon extends StatefulWidget {
  const PulsingBeacon({
    super.key,
    this.color = Palette.emerald,
    this.size = 10,
  });

  final Color color;
  final double size;

  @override
  State<PulsingBeacon> createState() => _PulsingBeaconState();
}

class _PulsingBeaconState extends State<PulsingBeacon>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1700),
    )..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final disabled = MediaQuery.of(context).disableAnimations;
    return SizedBox(
      width: widget.size * 2.2,
      height: widget.size * 2.2,
      child: AnimatedBuilder(
        animation: _ctrl,
        builder: (context, _) {
          final v = disabled ? 0.0 : _ctrl.value;
          return Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: widget.size * (1 + v * 1.2),
                height: widget.size * (1 + v * 1.2),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: widget.color.withValues(alpha: (1 - v) * 0.45),
                ),
              ),
              Container(
                width: widget.size,
                height: widget.size,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: widget.color,
                  boxShadow: [
                    BoxShadow(
                      color: widget.color.withValues(alpha: 0.7),
                      blurRadius: 8,
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// ===========================================================================
// 9. Animated Shimmer Highlight Pill (e.g. "2+ Years Experience")
// ===========================================================================
class ShimmerBadge extends StatefulWidget {
  const ShimmerBadge({
    super.key,
    required this.child,
    this.accent = Palette.amber,
  });

  final Widget child;
  final Color accent;

  @override
  State<ShimmerBadge> createState() => _ShimmerBadgeState();
}

class _ShimmerBadgeState extends State<ShimmerBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    )..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final disabled = MediaQuery.of(context).disableAnimations;
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (context, child) {
        final slide = disabled ? -1.0 : (_ctrl.value * 2.6) - 0.8;
        return Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: widget.accent.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: widget.accent.withValues(alpha: 0.48),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: widget.accent.withValues(alpha: 0.18),
                blurRadius: 20,
                spreadRadius: 0,
              ),
            ],
          ),
          child: Stack(
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
                child: child,
              ),
              if (!disabled)
                Positioned.fill(
                  child: IgnorePointer(
                    child: FractionallySizedBox(
                      widthFactor: 0.35,
                      alignment: Alignment(slide, 0),
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.transparent,
                              Colors.white.withValues(alpha: 0.18),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
      child: widget.child,
    );
  }
}

// ===========================================================================
// 10. Infinite Seamless Tech Stack Marquee Ribbon
// ===========================================================================
class InfiniteMarquee extends StatefulWidget {
  const InfiniteMarquee({
    super.key,
    required this.items,
  });

  final List<String> items;

  @override
  State<InfiniteMarquee> createState() => _InfiniteMarqueeState();
}

class _InfiniteMarqueeState extends State<InfiniteMarquee>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  final _rowKey = GlobalKey();
  double _loopWidth = 0;
  bool _paused = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 26),
    )..repeat();
    WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
  }

  void _measure() {
    if (!mounted) return;
    final box = _rowKey.currentContext?.findRenderObject();
    if (box is RenderBox && box.hasSize && box.size.width > 0) {
      if ((_loopWidth - box.size.width).abs() > 1) {
        setState(() => _loopWidth = box.size.width);
      }
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Widget _buildStrip({Key? key}) {
    return Row(
      key: key,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final item in widget.items)
          Container(
            margin: const EdgeInsets.only(right: 14),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
            decoration: BoxDecoration(
              color: Palette.surface,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: Palette.line),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(
                    color: Palette.teal,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  item,
                  style: AppText.mono(13.5, color: Palette.ink),
                ),
              ],
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final disabled = MediaQuery.of(context).disableAnimations;
    return MouseRegion(
      onEnter: (_) {
        if (!_paused) {
          _paused = true;
          _ctrl.stop();
        }
      },
      onExit: (_) {
        if (_paused && !disabled) {
          _paused = false;
          _ctrl.repeat();
        }
      },
      child: ShaderMask(
        shaderCallback: (bounds) => const LinearGradient(
          colors: [
            Colors.transparent,
            Colors.white,
            Colors.white,
            Colors.transparent,
          ],
          stops: [0.0, 0.08, 0.92, 1.0],
        ).createShader(bounds),
        blendMode: BlendMode.dstIn,
        child: ClipRect(
          child: SizedBox(
            height: 50,
            width: double.infinity,
            child: AnimatedBuilder(
              animation: _ctrl,
              builder: (context, child) {
                final dx = (disabled || _loopWidth <= 0)
                    ? 0.0
                    : -(_ctrl.value * _loopWidth);
                return OverflowBox(
                  alignment: Alignment.centerLeft,
                  minWidth: 0,
                  maxWidth: double.infinity,
                  child: Transform.translate(
                    offset: Offset(dx, 0),
                    child: child,
                  ),
                );
              },
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildStrip(key: _rowKey),
                  _buildStrip(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ===========================================================================
// 11. Helpers: GradientText, GlassContainer, FloatingBob
// ===========================================================================
class GradientText extends StatelessWidget {
  const GradientText(
    this.text, {
    super.key,
    required this.style,
    required this.gradient,
    this.textAlign,
  });

  final String text;
  final TextStyle style;
  final Gradient gradient;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (bounds) => gradient.createShader(
        Rect.fromLTWH(0, 0, bounds.width, bounds.height),
      ),
      child: Text(text, style: style, textAlign: textAlign),
    );
  }
}

class GlassContainer extends StatelessWidget {
  const GlassContainer({
    super.key,
    required this.child,
    this.borderRadius = 18,
    this.padding = const EdgeInsets.all(14),
    this.borderColor,
    this.blur = 14,
  });

  final Widget child;
  final double borderRadius;
  final EdgeInsetsGeometry padding;
  final Color? borderColor;
  final double blur;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: Palette.glass,
            borderRadius: BorderRadius.circular(borderRadius),
            border: Border.all(
              color: borderColor ?? Palette.lineStrong.withValues(alpha: 0.7),
              width: 1.1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.35),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

class FloatingBob extends StatefulWidget {
  const FloatingBob({
    super.key,
    required this.child,
    this.amplitude = 7,
    this.duration = const Duration(milliseconds: 3400),
    this.phaseOffset = 0.0,
  });

  final Widget child;
  final double amplitude;
  final Duration duration;
  final double phaseOffset;

  @override
  State<FloatingBob> createState() => _FloatingBobState();
}

class _FloatingBobState extends State<FloatingBob>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: widget.duration)
      ..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.of(context).disableAnimations) return widget.child;
    return AnimatedBuilder(
      animation: _ctrl,
      child: widget.child,
      builder: (context, child) {
        final angle = (_ctrl.value + widget.phaseOffset) * math.pi * 2;
        return Transform.translate(
          offset: Offset(0, math.sin(angle) * widget.amplitude),
          child: child,
        );
      },
    );
  }
}

// ===========================================================================
// 12. Animated Real-Time Signal Mesh Visual (for Open-Source Packages banner)
// ===========================================================================
class RealtimeSignalCanvas extends StatefulWidget {
  const RealtimeSignalCanvas({
    super.key,
    this.accent = const Color(0xFF818CF8),
  });

  final Color accent;

  @override
  State<RealtimeSignalCanvas> createState() => _RealtimeSignalCanvasState();
}

class _RealtimeSignalCanvasState extends State<RealtimeSignalCanvas>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3600),
    )..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final disabled = MediaQuery.of(context).disableAnimations;
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _ctrl,
        builder: (context, _) {
          return CustomPaint(
            painter: _RealtimeSignalPainter(
              progress: disabled ? 0.35 : _ctrl.value,
              accent: widget.accent,
            ),
            size: Size.infinite,
          );
        },
      ),
    );
  }
}

class _RealtimeSignalPainter extends CustomPainter {
  _RealtimeSignalPainter({
    required this.progress,
    required this.accent,
  });

  final double progress;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final nodes = <Offset>[
      Offset(size.width * 0.66, size.height * 0.22),
      Offset(size.width * 0.86, size.height * 0.32),
      Offset(size.width * 0.74, size.height * 0.64),
      Offset(size.width * 0.92, size.height * 0.74),
    ];

    final edges = <(int, int)>[
      (0, 1),
      (0, 2),
      (1, 2),
      (1, 3),
      (2, 3),
    ];

    final linePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.16)
      ..strokeWidth = 1.4
      ..style = PaintingStyle.stroke;

    for (var i = 0; i < edges.length; i++) {
      final a = nodes[edges[i].$1];
      final b = nodes[edges[i].$2];
      canvas.drawLine(a, b, linePaint);

      // Animated traveling signal packet dot along each edge
      final t = (progress + i * 0.21) % 1.0;
      final packet = Offset.lerp(a, b, t)!;
      canvas.drawCircle(
        packet,
        6,
        Paint()
          ..color = Palette.cyan.withValues(alpha: 0.32)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
      );
      canvas.drawCircle(
        packet,
        2.8,
        Paint()..color = Colors.white.withValues(alpha: 0.92),
      );
    }

    // Pulsing concentric rings on primary hub node
    final hub = nodes[1];
    final pulse = progress;
    canvas.drawCircle(
      hub,
      14 + 34 * pulse,
      Paint()
        ..color = Colors.white.withValues(alpha: (1 - pulse) * 0.24)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4,
    );

    // Draw nodes
    for (final n in nodes) {
      canvas.drawCircle(
        n,
        9,
        Paint()..color = accent.withValues(alpha: 0.28),
      );
      canvas.drawCircle(
        n,
        4.5,
        Paint()..color = Colors.white.withValues(alpha: 0.9),
      );
    }
  }

  @override
  bool shouldRepaint(_RealtimeSignalPainter old) =>
      old.progress != progress || old.accent != accent;
}
