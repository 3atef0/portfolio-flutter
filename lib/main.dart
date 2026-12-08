import 'package:flutter/material.dart';

import 'sections_bottom.dart';
import 'sections_mid.dart';
import 'sections_top.dart';
import 'ui.dart';

void main() => runApp(const PortfolioApp());

class PortfolioApp extends StatefulWidget {
  const PortfolioApp({super.key});

  @override
  State<PortfolioApp> createState() => _PortfolioAppState();
}

class _PortfolioAppState extends State<PortfolioApp> {
  String lang = 'en';

  @override
  Widget build(BuildContext context) {
    final ar = lang == 'ar';
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ahmed Atef Basha — Flutter Developer',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: kInk,
        fontFamily: 'Inter',
        colorScheme: ColorScheme.fromSeed(
          seedColor: kAccent,
          brightness: Brightness.dark,
        ),
      ),
      home: Directionality(
        textDirection: ar ? TextDirection.rtl : TextDirection.ltr,
        child: SitePage(
          lang: lang,
          onToggleLang: () => setState(() => lang = ar ? 'en' : 'ar'),
        ),
      ),
    );
  }
}

class SitePage extends StatefulWidget {
  const SitePage({super.key, required this.lang, required this.onToggleLang});

  final String lang;
  final VoidCallback onToggleLang;

  @override
  State<SitePage> createState() => _SitePageState();
}

class _SitePageState extends State<SitePage> {
  final ScrollController _scroll = ScrollController();
  final GlobalKey _heroKey = GlobalKey();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _workKey = GlobalKey();
  final GlobalKey _stackKey = GlobalKey();
  final GlobalKey _journeyKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();
  bool _scrolled = false;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scroll.removeListener(_onScroll);
    _scroll.dispose();
    super.dispose();
  }

  void _onScroll() {
    final s = _scroll.offset > 24;
    if (s != _scrolled) setState(() => _scrolled = s);
  }

  void _go(String id) {
    if (id == 'top') {
      _scroll.animateTo(0,
          duration: const Duration(milliseconds: 600), curve: Curves.easeOutCubic);
      return;
    }
    final key = {
      'about': _aboutKey,
      'work': _workKey,
      'stack': _stackKey,
      'journey': _journeyKey,
      'contact': _contactKey,
    }[id];
    final ctx = key?.currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 650),
      curve: Curves.easeOutCubic,
      alignment: 0.03,
    );
  }

  @override
  Widget build(BuildContext context) {
    final lang = widget.lang;
    return Scaffold(
      backgroundColor: kInk,
      body: Stack(
        children: [
          SingleChildScrollView(
            controller: _scroll,
            child: Column(
              children: [
                const SizedBox(height: 72),
                KeyedSubtree(
                  key: _heroKey,
                  child: HeroSection(
                    lang: lang,
                    controller: _scroll,
                    onWork: () => _go('work'),
                    onContact: () => _go('contact'),
                  ),
                ),
                Marquee(
                  lang: lang,
                  items: const [
                    'Flutter',
                    'Dart',
                    'BLoC',
                    'Cubit',
                    'Firebase',
                    'Cloud Firestore',
                    'REST APIs',
                    'Dio',
                    'Hive',
                    'Git',
                  ],
                ),
                StatsBar(lang: lang, controller: _scroll),
                KeyedSubtree(
                  key: _aboutKey,
                  child: AboutSection(lang: lang, controller: _scroll),
                ),
                KeyedSubtree(
                  key: _workKey,
                  child: WorkSection(lang: lang, controller: _scroll),
                ),
                KeyedSubtree(
                  key: _stackKey,
                  child: StackSection(lang: lang, controller: _scroll),
                ),
                KeyedSubtree(
                  key: _journeyKey,
                  child: JourneySection(lang: lang, controller: _scroll),
                ),
                KeyedSubtree(
                  key: _contactKey,
                  child: ContactSection(lang: lang, controller: _scroll),
                ),
                SiteFooter(lang: lang),
              ],
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SiteNav(
              lang: lang,
              scrolled: _scrolled,
              onToggle: widget.onToggleLang,
              onGo: _go,
            ),
          ),
        ],
      ),
    );
  }
}
