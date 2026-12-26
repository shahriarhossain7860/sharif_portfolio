import 'package:flutter/material.dart';

import 'animations.dart';
import 'sections.dart';
import 'theme.dart';
import 'widgets.dart';

void main() => runApp(const PortfolioApp());

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sharif Shahriar Hossain | Flutter & Flame Developer',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      home: const PortfolioPage(),
    );
  }
}

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  final _scroll = ScrollController();
  final _scrollOffset = ValueNotifier<double>(0);
  final Map<SectionId, GlobalKey> _keys = {
    for (final s in SectionId.values) s: GlobalKey(),
  };

  bool _showIntro = true;
  bool _introCompleted = false;
  double _scrollProgress = 0;
  bool _showBackToTop = false;
  SectionId? _activeSection;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scroll.removeListener(_onScroll);
    _scroll.dispose();
    _scrollOffset.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scroll.hasClients) return;
    final offset = _scroll.offset;
    final max = _scroll.position.maxScrollExtent;
    _scrollOffset.value = offset;

    final progress = max > 0 ? (offset / max).clamp(0.0, 1.0) : 0.0;
    final showTop = offset > 420;
    final active = _detectActiveSection();

    if ((progress - _scrollProgress).abs() > 0.004 ||
        showTop != _showBackToTop ||
        active != _activeSection) {
      setState(() {
        _scrollProgress = progress;
        _showBackToTop = showTop;
        _activeSection = active;
      });
    }
  }

  SectionId? _detectActiveSection() {
    SectionId? current;
    for (final s in SectionId.values) {
      final ctx = _keys[s]?.currentContext;
      if (ctx == null) continue;
      final render = ctx.findRenderObject();
      if (render is! RenderBox || !render.hasSize) continue;
      final dy = render.localToGlobal(Offset.zero).dy;
      if (dy <= 220) {
        current = s;
      }
    }
    return current;
  }

  Duration get _duration => MediaQuery.of(context).disableAnimations
      ? Duration.zero
      : const Duration(milliseconds: 620);

  void _go(SectionId id) {
    final ctx = _keys[id]?.currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(
      ctx,
      duration: _duration,
      curve: Curves.easeInOutCubic,
    );
  }

  void _top() {
    if (!_scroll.hasClients) return;
    _scroll.animateTo(0, duration: _duration, curve: Curves.easeInOutCubic);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      endDrawer: MenuDrawer(
        onSelect: (id) {
          Navigator.of(context).pop();
          _go(id);
        },
      ),
      body: Stack(
        children: [
          // Animated ambient mesh & parallax blueprint dot grid
          Positioned.fill(
            child: AmbientMeshBackground(scrollOffset: _scrollOffset),
          ),
          // Main page content (NavBar kept outside SelectionArea so clicks never
          // compete with text selection on macOS / Safari)
          Column(
            children: [
              NavBar(
                onNavigate: _go,
                onTop: _top,
                onMenu: () => _scaffoldKey.currentState?.openEndDrawer(),
                activeSection: _activeSection,
                scrollProgress: _scrollProgress,
              ),
              Expanded(
                child: SelectionArea(
                  child: SingleChildScrollView(
                    controller: _scroll,
                    child: Column(
                      children: [
                        HeroSection(
                          onProjects: () => _go(SectionId.projects),
                          onContact: () => _go(SectionId.contact),
                          introCompleted: _introCompleted,
                        ),
                        AboutSection(
                          key: _keys[SectionId.about],
                          scrollListenable: _scrollOffset,
                        ),
                        ExperienceSection(
                          key: _keys[SectionId.experience],
                          scrollListenable: _scrollOffset,
                        ),
                        ProjectsSection(
                          key: _keys[SectionId.projects],
                          scrollListenable: _scrollOffset,
                        ),
                        PackagesSection(
                          key: _keys[SectionId.packages],
                          scrollListenable: _scrollOffset,
                        ),
                        SkillsSection(
                          key: _keys[SectionId.skills],
                          scrollListenable: _scrollOffset,
                        ),
                        EducationSection(
                          key: _keys[SectionId.education],
                          scrollListenable: _scrollOffset,
                        ),
                        ContactSection(
                          key: _keys[SectionId.contact],
                          scrollListenable: _scrollOffset,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          // Floating back-to-top button
          Positioned(
            right: 24,
            bottom: 24,
            child: AnimatedScale(
              scale: _showBackToTop ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutBack,
              child: AnimatedOpacity(
                opacity: _showBackToTop ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 200),
                child: MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: GestureDetector(
                    onTap: _top,
                    child: GlassContainer(
                      borderRadius: 16,
                      padding: const EdgeInsets.all(13),
                      borderColor: Palette.teal.withValues(alpha: 0.55),
                      child: const Icon(
                        Icons.keyboard_arrow_up_rounded,
                        color: Palette.cyan,
                        size: 24,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          // Opening 2+ Years Experience animated intro overlay
          if (_showIntro)
            Positioned.fill(
              child: ExperienceIntroOverlay(
                onFinished: () {
                  if (!mounted) return;
                  setState(() {
                    _showIntro = false;
                    _introCompleted = true;
                  });
                },
              ),
            ),
        ],
      ),
    );
  }
}
