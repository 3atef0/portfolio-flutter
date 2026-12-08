import 'package:flutter/material.dart';

import 'content.dart';
import 'ui.dart';

// ---------------------------------------------------------------- nav
class SiteNav extends StatelessWidget {
  const SiteNav({
    super.key,
    required this.lang,
    required this.onToggle,
    required this.onGo,
    required this.scrolled,
  });

  final String lang;
  final VoidCallback onToggle;
  final void Function(String id) onGo;
  final bool scrolled;

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final wide = isWide(w);
    final links = <(String, T)>[
      ('about', C.navAbout),
      ('work', C.navWork),
      ('stack', C.navStack),
      ('journey', C.navJourney),
      ('contact', C.navContact),
    ];

    return ClipRect(
      child: Builder(
        builder: (context) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          height: 72,
          decoration: BoxDecoration(
            color: scrolled ? const Color(0xF206070A) : Colors.transparent,
            border: Border(
              bottom: BorderSide(color: scrolled ? kLine : Colors.transparent),
            ),
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: kWrap),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: padFor(w)),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => onGo('top'),
                      child: MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 9,
                              height: 9,
                              decoration: BoxDecoration(
                                color: kAccent,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: kAccent.withValues(alpha: 0.28),
                                    blurRadius: 0,
                                    spreadRadius: 4,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 11),
                            Text(
                              C.brand,
                              style: tx(
                                lang: lang,
                                size: 16,
                                weight: 600,
                                display: true,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Spacer(),
                    if (wide)
                      Row(
                        children: [
                          for (final l in links)
                            _NavLink(
                              label: l.$2(lang),
                              lang: lang,
                              onTap: () => onGo(l.$1),
                            ),
                        ],
                      ),
                    if (wide) const Spacer(),
                    _LangButton(lang: lang, onTap: onToggle),
                    const SizedBox(width: 10),
                    if (wide)
                      Btn(
                        label: C.navHire(lang),
                        lang: lang,
                        small: true,
                        onTap: () => openUrl('mailto:${C.email}'),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavLink extends StatefulWidget {
  const _NavLink({required this.label, required this.lang, required this.onTap});
  final String label;
  final String lang;
  final VoidCallback onTap;

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Text(
            widget.label,
            style: tx(
              lang: widget.lang,
              size: 14.5,
              color: _hover ? kText : kMuted,
            ),
          ),
        ),
      ),
    );
  }
}

class _LangButton extends StatelessWidget {
  const _LangButton({required this.lang, required this.onTap});
  final String lang;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ar = lang == 'ar';
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: kLine),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('EN',
                  style: tx(
                      lang: 'en',
                      size: 11,
                      mono: true,
                      color: ar ? kMuted : kText)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: Text('/',
                    style: tx(lang: 'en', size: 11, mono: true, color: kMuted2)),
              ),
              Text('ع',
                  style: tx(
                      lang: 'ar',
                      size: 11,
                      mono: true,
                      color: ar ? kText : kMuted)),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------- hero
class HeroSection extends StatelessWidget {
  const HeroSection({
    super.key,
    required this.lang,
    required this.controller,
    required this.onWork,
    required this.onContact,
  });

  final String lang;
  final ScrollController controller;
  final VoidCallback onWork;
  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final wide = isWide(w);
    final copy = _HeroCopy(
      lang: lang,
      controller: controller,
      onWork: onWork,
      onContact: onContact,
      wide: wide,
    );
    final portrait = _Portrait(lang: lang, controller: controller, width: wide ? 400 : 330);

    return Stack(
      children: [
        Positioned.fill(
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(0.55, -0.75),
                  radius: 1.1,
                  colors: [
                    kViolet.withValues(alpha: 0.22),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ),
        Positioned.fill(
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(-0.8, -0.9),
                  radius: 0.9,
                  colors: [
                    kCyan.withValues(alpha: 0.10),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(
            padFor(w),
            wide ? 34 : 26,
            padFor(w),
            wide ? 46 : 30,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: kWrap),
              child: wide
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(flex: 11, child: copy),
                        const SizedBox(width: 56),
                        Expanded(flex: 9, child: portrait),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        copy,
                        const SizedBox(height: 34),
                        Center(child: portrait),
                      ],
                    ),
            ),
          ),
        ),
      ],
    );
  }
}

class _HeroCopy extends StatelessWidget {
  const _HeroCopy({
    required this.lang,
    required this.controller,
    required this.onWork,
    required this.onContact,
    required this.wide,
  });

  final String lang;
  final ScrollController controller;
  final VoidCallback onWork;
  final VoidCallback onContact;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h1 = w >= 1200 ? 84.0 : (w >= 900 ? 62.0 : (w >= 620 ? 52.0 : 42.0));
    final ar = lang == 'ar';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Reveal(
          controller: controller,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: kLine),
              color: const Color(0x05FFFFFF),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const _Pulse(),
                const SizedBox(width: 10),
                Text(
                  C.status(lang).toUpperCase(),
                  style: tx(
                    lang: lang,
                    size: 11,
                    mono: true,
                    color: kMuted,
                    spacing: ar ? 0 : 1.6,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text('·',
                      style: tx(lang: lang, size: 12, color: kMuted2)),
                ),
                Text(C.city(lang),
                    style: tx(lang: lang, size: 12.5, color: kMuted2)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 22),
        Reveal(
          controller: controller,
          delay: 60,
          child: Text(
            C.heroName,
            style: tx(
              lang: 'en',
              size: h1,
              weight: 600,
              display: true,
              height: 0.98,
              spacing: -0.045 * h1,
            ),
          ),
        ),
        const SizedBox(height: 18),
        Reveal(
          controller: controller,
          delay: 120,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 430),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  C.role(lang).toUpperCase(),
                  style: tx(
                    lang: lang,
                    size: 11,
                    mono: true,
                    color: kAccent,
                    spacing: ar ? 0 : 2,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  C.lede(lang),
                  style: tx(lang: lang, size: 16.5, color: kMuted, height: 1.62),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 28),
        Reveal(
          controller: controller,
          delay: 180,
          child: Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              Btn(label: C.ctaWork(lang), lang: lang, primary: true, onTap: onWork),
              Btn(label: C.ctaContact(lang), lang: lang, onTap: onContact),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Reveal(
          controller: controller,
          delay: 240,
          child: Text(
            C.heroNote(lang),
            style: tx(lang: lang, size: 13, color: kMuted2),
          ),
        ),
      ],
    );
  }
}

class _Pulse extends StatefulWidget {
  const _Pulse();

  @override
  State<_Pulse> createState() => _PulseState();
}

class _PulseState extends State<_Pulse> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2600),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (context, _) {
        final t = _c.value;
        return SizedBox(
          width: 16,
          height: 16,
          child: Center(
            child: Container(
              width: 7,
              height: 7,
              decoration: BoxDecoration(
                color: kAccent,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: kAccent.withValues(alpha: 0.45 * (1 - t)),
                    blurRadius: 0,
                    spreadRadius: 1 + 8 * t,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _Portrait extends StatelessWidget {
  const _Portrait({required this.lang, required this.controller, required this.width});

  final String lang;
  final ScrollController controller;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Reveal(
      controller: controller,
      delay: 160,
      child: SizedBox(
        width: width,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(26),
              child: AspectRatio(
                aspectRatio: 4 / 5,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      'assets/img/me.jpg',
                      fit: BoxFit.cover,
                      alignment: const Alignment(0, -0.45),
                    ),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            const Color(0x5706070A),
                            Colors.transparent,
                            Colors.transparent,
                            const Color(0x9E06070A),
                          ],
                          stops: const [0, 0.34, 0.62, 1],
                        ),
                      ),
                    ),
                    PositionedDirectional(
                      start: 18,
                      end: 18,
                      bottom: 18,
                      child: Text(
                        C.portraitTag(lang).toUpperCase(),
                        style: tx(
                          lang: lang,
                          size: 10.5,
                          mono: true,
                          color: const Color(0xB8FFFFFF),
                          spacing: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            PositionedDirectional(
              top: 38,
              start: -16,
              child: _Chip('Flutter', accent: true),
            ),
            PositionedDirectional(
              top: width * 0.44,
              end: -14,
              child: _Chip('Dart'),
            ),
            PositionedDirectional(
              bottom: width * 0.22,
              start: -22,
              child: _Chip('Firebase'),
            ),
          ],
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip(this.label, {this.accent = false});
  final String label;
  final bool accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xA80A0C11),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: accent ? kAccent.withValues(alpha: 0.45) : kLineStrong,
        ),
      ),
      child: Text(
        label,
        style: tx(
          lang: 'en',
          size: 11.5,
          mono: true,
          color: accent ? kAccent : kText,
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------- stats
class StatsBar extends StatelessWidget {
  const StatsBar({super.key, required this.lang, required this.controller});

  final String lang;
  final ScrollController controller;

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final cells = <(String, T)>[
      ('06', C.stat1),
      ('90', C.stat2),
      ('2024', C.stat3),
      (C.stat4Value(lang), C.stat4),
    ];

    return Container(
      decoration: const BoxDecoration(
        color: kInk2,
        border: Border(bottom: BorderSide(color: kLine)),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: kWrap),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: padFor(w)),
            child: isMid(w)
                ? Row(
                    children: [
                      for (var i = 0; i < cells.length; i++) ...[
                        if (i > 0) Container(width: 1, height: 62, color: kLine),
                        Expanded(
                          child: Reveal(
                            controller: controller,
                            delay: 80 * i,
                            child: _StatCell(
                              value: cells[i].$1,
                              label: cells[i].$2(lang),
                              lang: lang,
                            ),
                          ),
                        ),
                      ],
                    ],
                  )
                : Column(
                    children: [
                      Row(
                        children: [
                          for (var i = 0; i < 2; i++) ...[
                            if (i > 0) Container(width: 1, height: 62, color: kLine),
                            Expanded(
                              child: _StatCell(
                                value: cells[i].$1,
                                label: cells[i].$2(lang),
                                lang: lang,
                              ),
                            ),
                          ],
                        ],
                      ),
                      Container(height: 1, color: kLine),
                      Row(
                        children: [
                          for (var i = 2; i < 4; i++) ...[
                            if (i > 2) Container(width: 1, height: 62, color: kLine),
                            Expanded(
                              child: _StatCell(
                                value: cells[i].$1,
                                label: cells[i].$2(lang),
                                lang: lang,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class _StatCell extends StatelessWidget {
  const _StatCell({required this.value, required this.label, required this.lang});

  final String value;
  final String label;
  final String lang;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: tx(
              lang: lang,
              size: 26,
              weight: 600,
              display: true,
              height: 1.1,
            ),
          ),
          const SizedBox(height: 7),
          Text(label, style: tx(lang: lang, size: 13, color: kMuted2)),
        ],
      ),
    );
  }
}
