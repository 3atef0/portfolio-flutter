import 'package:flutter/material.dart';

import 'content.dart';
import 'ui.dart';

// ---------------------------------------------------------------- stack
class StackSection extends StatelessWidget {
  const StackSection({super.key, required this.lang, required this.controller});

  final String lang;
  final ScrollController controller;

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final pad = padFor(w);
    final wide = isMid(w);

    Widget block(int i) => Container(
          padding: const EdgeInsets.all(26),
          decoration: const BoxDecoration(color: kInk),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                stackBlocks[i].title(lang).toUpperCase(),
                style: tx(
                  lang: lang,
                  size: 10.5,
                  mono: true,
                  color: kMuted2,
                  spacing: lang == 'ar' ? 0 : 1.8,
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final t in stackBlocks[i].tags) Tag(t, lang: lang, large: true),
                ],
              ),
            ],
          ),
        );

    final grid = wide
        ? Column(
            children: [
              IntrinsicHeight(
                child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  Expanded(child: block(0)),
                  Container(width: 1, color: kLine),
                  Expanded(child: block(1)),
                ]),
              ),
              Container(height: 1, color: kLine),
              IntrinsicHeight(
                child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  Expanded(child: block(2)),
                  Container(width: 1, color: kLine),
                  Expanded(child: block(3)),
                ]),
              ),
            ],
          )
        : Column(
            children: [
              for (var i = 0; i < 4; i++) ...[
                if (i > 0) Container(height: 1, color: kLine),
                block(i),
              ],
            ],
          );

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [kInk2, kInk],
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: pad, vertical: isWide(w) ? 96 : 64),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: kWrap),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Reveal(
                  controller: controller,
                  child: SectionHead(
                    index: '03',
                    label: C.stackKicker,
                    title: C.stackTitle,
                    lang: lang,
                  ),
                ),
                const SizedBox(height: 44),
                Reveal(
                  controller: controller,
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: kLine),
                      borderRadius: BorderRadius.circular(22),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: grid,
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

// ---------------------------------------------------------------- journey
class JourneySection extends StatelessWidget {
  const JourneySection({super.key, required this.lang, required this.controller});

  final String lang;
  final ScrollController controller;

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final pad = padFor(w);
    final wide = isMid(w);

    final courses = <(String, String)>[
      ('Dart Fundamentals & Dart Deep Dive', 'Udemy'),
      ('Mastering Programming', 'Udemy'),
    ];

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: pad, vertical: isWide(w) ? 96 : 64),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: kWrap),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Reveal(
                controller: controller,
                child: SectionHead(
                  index: '04',
                  label: C.journeyKicker,
                  title: C.journeyTitle,
                  lang: lang,
                ),
              ),
              const SizedBox(height: 40),
              Container(height: 1, color: kLine),
              for (var i = 0; i < journey.length; i++)
                Reveal(
                  controller: controller,
                  delay: i * 80,
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 26),
                    decoration: const BoxDecoration(
                      border: Border(bottom: BorderSide(color: kLine)),
                    ),
                    child: wide
                        ? Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 150,
                                child: Text(
                                  journey[i].date(lang),
                                  style: tx(
                                    lang: lang,
                                    size: 12.5,
                                    mono: true,
                                    color: kMuted2,
                                    spacing: lang == 'ar' ? 0 : 1,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 24),
                              Expanded(child: _StepBody(step: journey[i], lang: lang)),
                            ],
                          )
                        : _StepBody(step: journey[i], lang: lang, stacked: true),
                  ),
                ),
              const SizedBox(height: 40),
              Reveal(
                controller: controller,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      C.courses(lang).toUpperCase(),
                      style: tx(
                        lang: lang,
                        size: 10.5,
                        mono: true,
                        color: kMuted2,
                        spacing: lang == 'ar' ? 0 : 1.8,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        for (final c in courses)
                          Container(
                            width: wide
                                ? ((w > kWrap + pad * 2 ? kWrap : w - pad * 2) - 12) / 2
                                : double.infinity,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 18, vertical: 16),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: kLine),
                              color: const Color(0x05FFFFFF),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(c.$1,
                                    style: tx(
                                        lang: lang, size: 14.5, weight: 500)),
                                const SizedBox(height: 4),
                                Text(c.$2,
                                    style: tx(
                                        lang: lang,
                                        size: 11,
                                        mono: true,
                                        color: kMuted2)),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StepBody extends StatelessWidget {
  const _StepBody({required this.step, required this.lang, this.stacked = false});

  final JourneyStep step;
  final String lang;
  final bool stacked;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (stacked) ...[
          Text(step.date(lang),
              style: tx(
                  lang: lang, size: 12.5, mono: true, color: kMuted2)),
          const SizedBox(height: 8),
        ],
        Text(
          step.title(lang),
          style: tx(lang: lang, size: 18, weight: 600, display: true, height: 1.2),
        ),
        const SizedBox(height: 7),
        Text(
          step.org(lang),
          style: tx(
            lang: lang,
            size: 12,
            mono: true,
            color: kAccent,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 10),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Text(
            step.body(lang),
            style: tx(lang: lang, size: 14.5, color: kMuted, height: 1.7),
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------- contact
class ContactSection extends StatelessWidget {
  const ContactSection({super.key, required this.lang, required this.controller});

  final String lang;
  final ScrollController controller;

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final pad = padFor(w);
    final wide = isMid(w);

    final links = <(String, String, String?)>[
      (C.lPhone(lang), C.phone, 'tel:+201032339451'),
      ('LinkedIn', C.linkedin, 'https://www.linkedin.com/in/ahmed-atef-basha'),
      ('GitHub', C.github, 'https://github.com/3atef0'),
      (C.lLocation(lang), C.city(lang), null),
    ];

    return Stack(
      children: [
        Positioned.fill(
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(0, 1.15),
                  radius: 0.9,
                  colors: [kViolet.withValues(alpha: 0.18), Colors.transparent],
                ),
              ),
            ),
          ),
        ),
        Container(
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: kLine)),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
                horizontal: pad, vertical: isWide(w) ? 104 : 68),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: kWrap),
                child: Column(
                  children: [
                    Reveal(
                      controller: controller,
                      child: Text(
                        '05 / ${C.contactKicker(lang)}',
                        style: tx(
                          lang: lang,
                          size: 11.5,
                          mono: true,
                          color: kAccent,
                          spacing: lang == 'ar' ? 0 : 1.8,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Reveal(
                      controller: controller,
                      delay: 60,
                      child: Text(
                        C.contactTitle(lang),
                        textAlign: TextAlign.center,
                        style: tx(
                          lang: lang,
                          size: w >= 900 ? 58 : (w >= 620 ? 42 : 32),
                          weight: 600,
                          display: true,
                          height: 1.1,
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Reveal(
                      controller: controller,
                      delay: 120,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 560),
                        child: Text(
                          C.contactLead(lang),
                          textAlign: TextAlign.center,
                          style: tx(
                              lang: lang, size: 15.5, color: kMuted, height: 1.7),
                        ),
                      ),
                    ),
                    const SizedBox(height: 38),
                    Reveal(
                      controller: controller,
                      delay: 180,
                      child: _MailLink(lang: lang),
                    ),
                    const SizedBox(height: 52),
                    Reveal(
                      controller: controller,
                      delay: 240,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(color: kLine),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: wide
                            ? IntrinsicHeight(
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.stretch,
                                  children: [
                                    for (var i = 0; i < links.length; i++) ...[
                                      if (i > 0) Container(width: 1, color: kLine),
                                      Expanded(child: _ContactCell(item: links[i], lang: lang)),
                                    ],
                                  ],
                                ),
                              )
                            : Column(
                                children: [
                                  for (var i = 0; i < links.length; i++) ...[
                                    if (i > 0) Container(height: 1, color: kLine),
                                    _ContactCell(item: links[i], lang: lang),
                                  ],
                                ],
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _MailLink extends StatefulWidget {
  const _MailLink({required this.lang});
  final String lang;

  @override
  State<_MailLink> createState() => _MailLinkState();
}

class _MailLinkState extends State<_MailLink> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: () => openUrl('mailto:${C.email}'),
        child: Container(
          padding: const EdgeInsets.only(bottom: 6),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: _hover ? kAccent : kLineStrong),
            ),
          ),
          child: Text(
            C.email,
            style: tx(
              lang: 'en',
              size: w >= 900 ? 30 : (w >= 620 ? 24 : 18),
              weight: 600,
              display: true,
              color: _hover ? kAccent : kText,
            ),
          ),
        ),
      ),
    );
  }
}

class _ContactCell extends StatelessWidget {
  const _ContactCell({required this.item, required this.lang});

  final (String, String, String?) item;
  final String lang;

  @override
  Widget build(BuildContext context) {
    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          item.$1.toUpperCase(),
          style: tx(
            lang: lang,
            size: 9.5,
            mono: true,
            color: kMuted2,
            spacing: lang == 'ar' ? 0 : 1.4,
          ),
        ),
        const SizedBox(height: 6),
        Text(item.$2, style: tx(lang: lang, size: 14.5)),
      ],
    );
    return MouseRegion(
      cursor: item.$3 == null ? SystemMouseCursors.basic : SystemMouseCursors.click,
      child: GestureDetector(
        onTap: item.$3 == null ? null : () => openUrl(item.$3!),
        child: Container(
          width: double.infinity,
          color: kInk2,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
          child: content,
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------- footer
class SiteFooter extends StatelessWidget {
  const SiteFooter({super.key, required this.lang});

  final String lang;

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    return Container(
      decoration: const BoxDecoration(
        color: kInk2,
        border: Border(top: BorderSide(color: kLine)),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: kWrap),
          child: Padding(
            padding: EdgeInsets.symmetric(
                horizontal: padFor(w), vertical: 26),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              runSpacing: 8,
              spacing: 16,
              children: [
                Text(C.footerLeft,
                    style: tx(lang: lang, size: 12.5, color: kMuted2)),
                Text(C.footerRight(lang),
                    style: tx(lang: lang, size: 11.5, mono: true, color: kMuted2)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
