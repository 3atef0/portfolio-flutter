import 'package:flutter/material.dart';

import 'content.dart';
import 'ui.dart';

// ---------------------------------------------------------------- about
class AboutSection extends StatelessWidget {
  const AboutSection({super.key, required this.lang, required this.controller});

  final String lang;
  final ScrollController controller;

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final wide = isWide(w);

    final copy = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < 3; i++) ...[
          if (i > 0) const SizedBox(height: 18),
          Text(
            [C.aboutP1, C.aboutP2, C.aboutP3][i](lang),
            style: tx(
              lang: lang,
              size: 16,
              color: i == 0 || i == 2 ? kText : kMuted,
              height: 1.72,
            ),
          ),
        ],
      ],
    );

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: padFor(w), vertical: wide ? 96 : 64),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: kWrap),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Reveal(
                controller: controller,
                child: SectionHead(
                  index: '01',
                  label: C.aboutKicker,
                  title: C.aboutTitle,
                  lang: lang,
                ),
              ),
              const SizedBox(height: 44),
              if (wide)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 12, child: Reveal(controller: controller, child: copy)),
                    const SizedBox(width: 56),
                    Expanded(
                      flex: 8,
                      child: Reveal(
                        controller: controller,
                        delay: 100,
                        child: _AboutCard(lang: lang),
                      ),
                    ),
                  ],
                )
              else
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Reveal(controller: controller, child: copy),
                    const SizedBox(height: 32),
                    Reveal(
                      controller: controller,
                      delay: 100,
                      child: _AboutCard(lang: lang),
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

class _AboutCard extends StatelessWidget {
  const _AboutCard({required this.lang});

  final String lang;

  @override
  Widget build(BuildContext context) {
    final rows = <(T, T)>[
      (C.kLooking, C.vLooking),
      (C.kBased, C.vBased),
      (C.kLangs, C.vLangs),
      (C.kState, C.vState),
    ];
    return Container(
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: kLine),
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0x09FFFFFF), Color(0x02FFFFFF)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            C.cardKicker(lang).toUpperCase(),
            style: tx(
              lang: lang,
              size: 10.5,
              mono: true,
              color: kAccent,
              spacing: lang == 'ar' ? 0 : 1.8,
            ),
          ),
          const SizedBox(height: 18),
          for (var i = 0; i < rows.length; i++) ...[
            if (i > 0) const Divider(height: 30, thickness: 1, color: kLine),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  rows[i].$1(lang).toUpperCase(),
                  style: tx(
                    lang: lang,
                    size: 10,
                    mono: true,
                    color: kMuted2,
                    spacing: lang == 'ar' ? 0 : 1.2,
                  ),
                ),
                const SizedBox(height: 5),
                Text(rows[i].$2(lang), style: tx(lang: lang, size: 15)),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------- work
class WorkSection extends StatelessWidget {
  const WorkSection({super.key, required this.lang, required this.controller});

  final String lang;
  final ScrollController controller;

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final pad = padFor(w);
    final contentW = (w > kWrap + pad * 2) ? kWrap : w - pad * 2;
    final cols = isWide(w) ? 3 : (isMid(w) ? 2 : 1);
    const gap = 22.0;
    final cardW = (contentW - gap * (cols - 1)) / cols;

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
                  index: '02',
                  label: C.workKicker,
                  title: C.workTitle,
                  sub: C.workSub,
                  lang: lang,
                ),
              ),
              const SizedBox(height: 44),
              Wrap(
                spacing: gap,
                runSpacing: gap,
                children: [
                  for (var i = 0; i < projects.length; i++)
                    SizedBox(
                      width: cardW,
                      child: Reveal(
                        controller: controller,
                        delay: (i % 3) * 80,
                        child: ProjectCard(
                          project: projects[i],
                          lang: lang,
                          width: cardW,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 36),
              Reveal(
                controller: controller,
                child: TextLink(
                  label: C.more(lang),
                  lang: lang,
                  arrow: true,
                  onTap: () => openUrl('https://github.com/3atef0'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProjectCard extends StatefulWidget {
  const ProjectCard({
    super.key,
    required this.project,
    required this.lang,
    required this.width,
  });

  final Project project;
  final String lang;
  final double width;

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final p = widget.project;
    final lang = widget.lang;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: () => openUrl(p.url),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 320),
          curve: Curves.easeOutCubic,
          transform: Matrix4.translationValues(0, _hover ? -6 : 0, 0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: _hover ? kAccent.withValues(alpha: 0.32) : kLine,
            ),
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF0F1218), Color(0xFF0B0D12)],
            ),
            boxShadow: _hover
                ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.55),
                      blurRadius: 40,
                      offset: const Offset(0, 24),
                    )
                  ]
                : null,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(21),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AspectRatio(
                  aspectRatio: 16 / 10,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      AnimatedScale(
                        duration: const Duration(milliseconds: 500),
                        scale: _hover ? 1.05 : 1.01,
                        child: Image.asset(
                          p.image,
                          fit: BoxFit.cover,
                          alignment: Alignment.center,
                        ),
                      ),
                      DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              const Color(0xD90B0D12),
                            ],
                            stops: const [0.55, 1],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  decoration: const BoxDecoration(
                    border: Border(top: BorderSide(color: kLine)),
                  ),
                  padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 188),
                    child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        p.num,
                        style: tx(
                          lang: lang,
                          size: 10.5,
                          mono: true,
                          color: kMuted2,
                          spacing: 1.6,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        p.title(lang),
                        style: tx(
                          lang: lang,
                          size: 18,
                          weight: 600,
                          display: true,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        p.body(lang),
                        style: tx(lang: lang, size: 13.5, color: kMuted, height: 1.6),
                      ),
                      const SizedBox(height: 14),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          for (final t in p.tags) Tag(t, lang: lang),
                        ],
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
    );
  }
}
