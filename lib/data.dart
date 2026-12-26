import 'package:flutter/material.dart';

import 'theme.dart';

// ---------------------------------------------------------------------------
// Contact details & identity (from updated CV)
// ---------------------------------------------------------------------------
const siteName = 'Sharif Shahriar Hossain';
const shortName = 'Sharif.';
const primaryRole = 'Mobile App Developer (Flutter)';
const email = 'shahriarhossain7860@gmail.com';
const phoneDisplay = '01689-937331';
const phoneLink = 'tel:+8801689937331';
const linkedinDisplay = 'linkedin.com/in/sharif-shahriar-hossain';
const linkedinUrl = 'https://linkedin.com/in/sharif-shahriar-hossain';
const githubDisplay = 'github.com/shahriarhossain7860';
const githubUrl = 'https://github.com/shahriarhossain7860';
const portfolioUrl = 'https://sharif-portfolio-web.vercel.app/';
const addressDisplay = 'Merul Badda, Dhaka, Bangladesh';

const roleTickerItems = <String>[
  'Flutter Mobile App Developer',
  'Flame 2D Game Developer',
  'Open-Source Package Author',
  'Android & iOS Store Publisher',
  'Riverpod & REST API Specialist',
];

const heroIntro =
    'Flutter-focused mobile app & game developer with 2 years of hands-on '
    'experience building clean, responsive user interfaces, integrating REST '
    'APIs, shipping 5 live apps to Google Play & the App Store, and publishing '
    'open-source Flutter packages on pub.dev.';

class StatMetric {
  const StatMetric({
    required this.target,
    required this.suffix,
    required this.label,
    required this.sublabel,
    required this.accent,
    this.highlight = false,
  });

  final int target;
  final String suffix;
  final String label;
  final String sublabel;
  final Color accent;
  final bool highlight;
}

const heroStats = <StatMetric>[
  StatMetric(
    target: 2,
    suffix: '+',
    label: 'Years Experience',
    sublabel: 'Production Flutter & Flame',
    accent: Palette.amber,
    highlight: true,
  ),
  StatMetric(
    target: 5,
    suffix: '',
    label: 'Live Apps',
    sublabel: 'Google Play & App Store',
    accent: Palette.teal,
  ),
  StatMetric(
    target: 1,
    suffix: '',
    label: 'pub.dev Package',
    sublabel: 'Open Source · MIT',
    accent: Color(0xFF818CF8),
  ),
  StatMetric(
    target: 3,
    suffix: '',
    label: 'Engineering Roles',
    sublabel: 'Local & Korea Remote',
    accent: Palette.cyan,
  ),
  StatMetric(
    target: 2520,
    suffix: '',
    label: 'Game Levels',
    sublabel: 'Babol Bird Shoter Plan',
    accent: Palette.emerald,
  ),
];

const aboutParagraphs = <String>[
  'I\'m a Flutter-focused mobile app developer based in Merul Badda, Dhaka, '
      'with 2 years of experience building clean, responsive user interfaces '
      'and integrating REST APIs across Android and iOS.',
  'I\'m skilled in state management with Riverpod, authentication, social '
      'login, payment gateway integration, Flame 2D game development, and '
      'end-to-end app publishing. Comfortable working independently or in '
      'distributed teams, I stay focused on meeting deadlines and delivering '
      'reliable, user-friendly applications.',
];

class AboutFact {
  const AboutFact({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;
}

const aboutFacts = <AboutFact>[
  AboutFact(
    icon: Icons.bolt_rounded,
    label: 'Experience',
    value: '2+ Years in Production Flutter & Flame Development',
  ),
  AboutFact(
    icon: Icons.business_center_outlined,
    label: 'Latest Role',
    value: 'Software Engineer at Focus IT Farm (Built Babol Bird Shoter)',
  ),
  AboutFact(
    icon: Icons.inventory_2_outlined,
    label: 'Open Source',
    value: 'Published realtime_orchestrator (v0.1.1) on pub.dev',
  ),
  AboutFact(
    icon: Icons.public_rounded,
    label: 'Global Work',
    value: 'Collaborated remotely with Anirix Studio, South Korea',
  ),
  AboutFact(
    icon: Icons.location_on_outlined,
    label: 'Location',
    value: 'Merul Badda, Dhaka, Bangladesh',
  ),
  AboutFact(
    icon: Icons.school_outlined,
    label: 'Degree',
    value: 'BSc in Computer Science & Engineering, East West University',
  ),
];

// ---------------------------------------------------------------------------
// Experience (updated CV order: Focus IT Farm -> Anirix Studio -> Softvence)
// ---------------------------------------------------------------------------
class Job {
  const Job({
    required this.role,
    required this.company,
    required this.place,
    required this.period,
    required this.points,
    required this.tags,
    this.isCurrent = false,
    this.badge,
  });

  final String role;
  final String company;
  final String place;
  final String period;
  final List<String> points;
  final List<String> tags;
  final bool isCurrent;
  final String? badge;
}

const jobs = <Job>[
  Job(
    role: 'Software Engineer',
    company: 'Focus IT Farm',
    place: 'Dhaka, Bangladesh',
    period: 'Oct 2026 – Dec 2026',
    badge: 'Flutter & Flame',
    points: [
      'Developed Babol Bird Shoter, a Flutter bubble shooter game published on the Google Play Store.',
      'Implemented game screens, level progression, and level designs using Flame.',
    ],
    tags: ['Flutter', 'Flame', 'Game Architecture', 'Google Play'],
  ),
  Job(
    role: 'Software Engineer',
    company: 'Anirix Studio',
    place: 'South Korea (Remote)',
    period: 'May 2026 – Sep 2026',
    badge: 'Remote · Korea',
    points: [
      'Developed and published YL Seoul, a production-ready application for Android and iOS.',
      'Integrated REST APIs with authentication and implemented scalable state management using Riverpod.',
      'Collaborated on features, bug fixes, stability, store configuration, testing, and release deployment.',
    ],
    tags: ['Flutter', 'Riverpod', 'REST APIs', 'iOS & Android'],
  ),
  Job(
    role: 'Junior Software Engineer',
    company: 'Softvence Agency',
    place: 'Dhaka, Bangladesh',
    period: 'Jan 2025 – Mar 2026',
    badge: '1 Year 3 Mos',
    points: [
      'Developed responsive Flutter UI components and improved performance by optimizing widgets and refactoring code.',
      'Integrated RESTful APIs, implemented social login, and assisted with payment gateway integration.',
      'Collaborated closely with designers and backend developers to enhance user experience.',
    ],
    tags: ['Flutter', 'RESTful APIs', 'Social Login', 'Payment Gateway'],
  ),
];

// ---------------------------------------------------------------------------
// Projects (all 5 published apps from updated CV)
// ---------------------------------------------------------------------------
enum ProjectFilter { all, games, apps, playStore, appStore }

extension ProjectFilterLabel on ProjectFilter {
  String get label => switch (this) {
        ProjectFilter.all => 'All Projects (5)',
        ProjectFilter.games => 'Games',
        ProjectFilter.apps => 'Mobile Apps',
        ProjectFilter.playStore => 'Play Store',
        ProjectFilter.appStore => 'App Store',
      };
}

class StoreLink {
  const StoreLink({
    required this.label,
    required this.url,
    required this.storeName,
  });

  final String label;
  final String url;
  final String storeName;
}

class Project {
  const Project({
    required this.name,
    required this.categoryLabel,
    required this.tagline,
    required this.highlights,
    required this.tags,
    required this.links,
    required this.gradient,
    required this.accent,
    required this.icon,
    required this.isGame,
    required this.isPlayStore,
    this.featuredBadge,
  });

  final String name;
  final String categoryLabel;
  final String tagline;
  final List<(String title, String detail)> highlights;
  final List<String> tags;
  final List<StoreLink> links;
  final List<Color> gradient;
  final Color accent;
  final IconData icon;
  final bool isGame;
  final bool isPlayStore;
  final String? featuredBadge;

  bool matches(ProjectFilter filter) => switch (filter) {
        ProjectFilter.all => true,
        ProjectFilter.games => isGame,
        ProjectFilter.apps => !isGame,
        ProjectFilter.playStore => isPlayStore,
        ProjectFilter.appStore => !isPlayStore,
      };
}

const projects = <Project>[
  Project(
    name: 'Babol Bird Shoter',
    categoryLabel: 'Bubble Shooter Game',
    tagline: 'Match-3 bubble physics, bird rescue & 2,520-level progression',
    featuredBadge: 'NEW · 2,520 LEVELS',
    highlights: [
      (
        'Gameplay',
        'Developed a bubble shooter game where players match 3+ same-color bubbles, complete objectives, and rescue birds for up to 3 stars.'
      ),
      (
        'Level System',
        'Built the level map and game screens for a 2,520-level design plan with free and premium tiers.'
      ),
      (
        'Level Design',
        'Implemented board patterns and curated stages featuring obstacles and staged objectives.'
      ),
    ],
    tags: ['Flutter', 'Flame', 'Game Physics', 'Level Systems'],
    links: [
      StoreLink(
        label: 'Google Play',
        storeName: 'Play Store',
        url: 'https://play.google.com/store/apps/details?id=com.sbtgroup.babolbirdshoter',
      ),
    ],
    gradient: [Color(0xFF0E4D64), Color(0xFF14B8A6), Color(0xFFF59E0B)],
    accent: Palette.amber,
    icon: Icons.sports_esports_rounded,
    isGame: true,
    isPlayStore: true,
  ),
  Project(
    name: 'YL Seoul',
    categoryLabel: 'K-POP Events & Lifestyle',
    tagline: 'Event discovery, ticketing, travel & lifestyle services',
    featuredBadge: 'SOUTH KOREA · LIVE',
    highlights: [
      (
        'Events & Booking',
        'Designed responsive interfaces for event discovery, ticketing, travel, and service management.'
      ),
      (
        'Data & Release',
        'Integrated REST APIs with Riverpod and contributed to testing, production builds, and Play Store publishing.'
      ),
    ],
    tags: ['Flutter', 'Riverpod', 'REST APIs', 'Android & iOS'],
    links: [
      StoreLink(
        label: 'Google Play',
        storeName: 'Play Store',
        url: 'https://play.google.com/store/apps/details?id=com.ylseoul.app',
      ),
    ],
    gradient: [Color(0xFF0A3A4A), Color(0xFF0D9488), Color(0xFF22D3EE)],
    accent: Palette.cyan,
    icon: Icons.confirmation_number_outlined,
    isGame: false,
    isPlayStore: true,
  ),
  Project(
    name: 'HRlynx',
    categoryLabel: 'AI-Powered HR Companion',
    tagline: 'AI HR personas, compliance updates & real-time guidance',
    highlights: [
      (
        'AI Assistance',
        'Implemented AI-powered HR personas, specialty insights, compliance updates, and chat-based experiences.'
      ),
      (
        'Dynamic Content',
        'Designed intuitive interfaces and integrated APIs to deliver real-time HR news and guidance.'
      ),
    ],
    tags: ['Flutter', 'REST APIs', 'AI Chat', 'Compliance'],
    links: [
      StoreLink(
        label: 'App Store',
        storeName: 'App Store',
        url: 'https://apps.apple.com/us/app/hrlynx/id6752120098',
      ),
    ],
    gradient: [Color(0xFF1E1B4B), Color(0xFF4338CA), Color(0xFF0EA5E9)],
    accent: Color(0xFF818CF8),
    icon: Icons.auto_awesome_rounded,
    isGame: false,
    isPlayStore: false,
  ),
  Project(
    name: 'The Focus Club',
    categoryLabel: 'Productivity App',
    tagline: 'Task breakdown, habit tracking, journaling & community',
    highlights: [
      (
        'Productivity Tools',
        'Implemented task breakdown, habit tracking, journaling, and progress monitoring workflows.'
      ),
      (
        'Community',
        'Designed features to support community interaction and shared daily experiences.'
      ),
    ],
    tags: ['Flutter', 'Habit Tracking', 'Journaling', 'Community'],
    links: [
      StoreLink(
        label: 'App Store',
        storeName: 'App Store',
        url: 'https://apps.apple.com/us/app/focus-club/id6754791692',
      ),
    ],
    gradient: [Color(0xFF064E3B), Color(0xFF059669), Color(0xFF34D399)],
    accent: Palette.emerald,
    icon: Icons.track_changes_rounded,
    isGame: false,
    isPlayStore: false,
  ),
  Project(
    name: 'Prevailing Wage Timekeeper',
    categoryLabel: 'Time Tracking & Compliance',
    tagline: 'Work-hour tracking, job locations, expenses & reporting',
    highlights: [
      (
        'Complete UI',
        'Designed and developed a clean, intuitive interface for accurate work-hour tracking and compliance.'
      ),
      (
        'Integration',
        'Connected backend APIs for time tracking, job and location management, expense logging, and reporting.'
      ),
    ],
    tags: ['Flutter', 'REST APIs', 'Time Tracking', 'Reporting'],
    links: [
      StoreLink(
        label: 'App Store',
        storeName: 'App Store',
        url: 'https://apps.apple.com/us/app/prevailing-wage-timekeeper/id6748244266',
      ),
    ],
    gradient: [Color(0xFF3B220B), Color(0xFFB45309), Color(0xFFF59E0B)],
    accent: Palette.amberLight,
    icon: Icons.timer_outlined,
    isGame: false,
    isPlayStore: false,
  ),
];

// ---------------------------------------------------------------------------
// Open-Source Packages (published on pub.dev)
// ---------------------------------------------------------------------------
class PublishedPackage {
  const PublishedPackage({
    required this.name,
    required this.subtitle,
    required this.version,
    required this.license,
    required this.installCommand,
    required this.monorepoModules,
    required this.highlights,
    required this.tags,
    required this.pubDevUrl,
    required this.githubUrl,
    required this.accent,
  });

  final String name;
  final String subtitle;
  final String version;
  final String license;
  final String installCommand;
  final List<String> monorepoModules;
  final List<(String title, String detail)> highlights;
  final List<String> tags;
  final String pubDevUrl;
  final String githubUrl;
  final Color accent;
}

const packages = <PublishedPackage>[
  PublishedPackage(
    name: 'realtime_orchestrator',
    subtitle: 'Dart & Flutter Package · WebSocket & Socket.IO Client Orchestration',
    version: 'v0.1.1',
    license: 'MIT',
    installCommand: 'flutter pub add realtime_orchestrator',
    monorepoModules: ['core', 'websocket', 'socket_io', 'flutter'],
    highlights: [
      (
        'Package Suite',
        'Published realtime_orchestrator and realtime_orchestrator_flutter to pub.dev under the MIT license, from a monorepo of four packages: core, websocket, socket_io, and flutter.'
      ),
      (
        'Flutter Integration',
        'Built widgets such as RealtimeClientScope and connection, health, recovery, and typed event builders, plus a lifecycle observer and a network restoration bridge.'
      ),
      (
        'Diagnostics',
        'Added a developer overlay showing connection status, RTT, queue depth, pending requests, retries, and TX/RX counters.'
      ),
    ],
    tags: ['Dart', 'Flutter', 'WebSocket', 'Socket.IO', 'MIT', 'Monorepo'],
    pubDevUrl: 'https://pub.dev/packages/realtime_orchestrator/versions/0.1.1',
    githubUrl: 'https://github.com/shahriarhossain7860/realtime_orchastretor',
    accent: Color(0xFF818CF8),
  ),
];

// ---------------------------------------------------------------------------
// Tech & Skills (all 5 CV groups + marquee stack)
// ---------------------------------------------------------------------------
const marqueeSkills = <String>[
  'Flutter',
  'Dart',
  'Flame Engine',
  'Riverpod',
  'WebSocket',
  'Socket.IO',
  'pub.dev',
  'Firebase',
  'RESTful APIs',
  'State Management',
  'Social Login',
  'Payment Gateway',
  'App Publishing',
  'Git',
  'Postman',
  'SQL',
  'Unit Testing',
  'OOP',
  'C++',
  'JavaScript',
  'Python',
];

class SkillGroup {
  const SkillGroup({
    required this.title,
    required this.icon,
    required this.accent,
    required this.items,
  });

  final String title;
  final IconData icon;
  final Color accent;
  final List<String> items;
}

const skillGroups = <SkillGroup>[
  SkillGroup(
    title: 'Languages',
    icon: Icons.code_rounded,
    accent: Palette.cyan,
    items: ['Dart', 'C++', 'JavaScript', 'Python'],
  ),
  SkillGroup(
    title: 'Frameworks & Technologies',
    icon: Icons.layers_outlined,
    accent: Palette.teal,
    items: ['Flutter', 'Flame', 'Riverpod', 'Firebase', 'RESTful APIs'],
  ),
  SkillGroup(
    title: 'Development Skills',
    icon: Icons.rocket_launch_outlined,
    accent: Palette.amber,
    items: [
      'State Management',
      'Authentication',
      'Social Login',
      'Payment Gateway Integration',
      'App Publishing',
    ],
  ),
  SkillGroup(
    title: 'Tools & Concepts',
    icon: Icons.build_outlined,
    accent: Palette.emerald,
    items: ['Git', 'Postman', 'SQL', 'OOP', 'Unit Testing'],
  ),
  SkillGroup(
    title: 'Soft Skills',
    icon: Icons.groups_outlined,
    accent: Color(0xFF818CF8),
    items: [
      'Teamwork',
      'Analytical Thinking',
      'Clear Communication',
      'Time Management',
    ],
  ),
];

// ---------------------------------------------------------------------------
// Education & Certificates
// ---------------------------------------------------------------------------
class EducationItem {
  const EducationItem({
    required this.title,
    required this.place,
    required this.period,
    required this.kind,
    required this.icon,
    this.linkLabel,
    this.linkUrl,
  });

  final String title;
  final String place;
  final String period;
  final String kind;
  final IconData icon;
  final String? linkLabel;
  final String? linkUrl;
}

const education = <EducationItem>[
  EducationItem(
    title: 'Bachelor of Science in Computer Science & Engineering',
    place: 'East West University',
    period: '05/2017 – 12/2022',
    kind: 'Degree',
    icon: Icons.school_rounded,
  ),
  EducationItem(
    title: 'Higher Secondary Certificate (HSC), Science',
    place: 'Govt. B. L. College, Khulna',
    period: '2014 – 2015',
    kind: 'Higher Secondary',
    icon: Icons.menu_book_rounded,
  ),
  EducationItem(
    title: 'App Development with Flutter',
    place: 'Ostad',
    period: '02/2025',
    kind: 'Certificate',
    icon: Icons.workspace_premium_rounded,
    linkLabel: 'View Certificate',
    linkUrl: 'https://ostad.app/share/certificate/c24184-sharif-shahriar-hossain',
  ),
];
