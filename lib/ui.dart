import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'content.dart';

// ---------------------------------------------------------------- palette
const kInk = Color(0xFF06070A);
const kInk2 = Color(0xFF0A0C11);
const kPanel = Color(0xFF0E1117);
const kLine = Color(0x17FFFFFF);
const kLineStrong = Color(0x2BFFFFFF);
const kText = Color(0xFFF1F2F6);
const kMuted = Color(0xFF9AA0B0);
const kMuted2 = Color(0xFF6F7686);
const kAccent = Color(0xFFC7F24E);
const kViolet = Color(0xFF7C5CFF);
const kCyan = Color(0xFF4FD1FF);

const kWrap = 1180.0;

double padFor(double w) => w < 620 ? 20 : (w < 1100 ? 32 : 48);
bool isWide(double w) => w >= 900;
bool isMid(double w) => w >= 620;

// ---------------------------------------------------------------- type
TextStyle tx({
  required String lang,
  double size = 16,
  double weight = 400,
  Color color = kText,
  double height = 1.5,
  double? spacing,
  bool display = false,
  bool mono = false,
}) {
  final isAr = lang == 'ar';
  final family = isAr
      ? 'IBMPlexArabic'
      : mono
          ? 'JetBrainsMono'
          : display
              ? 'SpaceGrotesk'
              : 'Inter';
  return TextStyle(
    fontFamily: family,
    fontSize: size,
    color: color,
    height: height,
    letterSpacing: isAr
        ? 0
        : (spacing ??
            (display
                ? -0.03 * size
                : mono
                    ? 0.04 * size
                    : -0.005 * size)),
    fontVariations: isAr ? null : [FontVariation('wght', weight)],
    fontWeight: isAr
        ? (weight >= 600 ? FontWeight.w600 : FontWeight.w400)
        : FontWeight.w400,
    decoration: TextDecoration.none,
  );
}

// ---------------------------------------------------------------- links
Future<void> openUrl(String url) async {
  final uri = Uri.parse(url);
  await launchUrl(uri, mode: LaunchMode.externalApplication);
}

// ---------------------------------------------------------------- reveal
class Reveal extends StatefulWidget {
  const Reveal({
    super.key,
    required this.child,
    this.delay = 0,
    this.controller,
  });

  final Widget child;
  final int delay;
  final ScrollController? controller;

  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 720),
  );
  bool _shown = false;

  @override
  void initState() {
    super.initState();
    widget.controller?.addListener(_check);
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  @override
  void dispose() {
    widget.controller?.removeListener(_check);
    _c.dispose();
    super.dispose();
  }

  void _check() {
    if (_shown || !mounted) return;
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return;
    final y = box.localToGlobal(Offset.zero).dy;
    final vh = MediaQuery.of(context).size.height;
    if (y < vh * 0.95) {
      _shown = true;
      if (widget.delay > 0) {
        Future.delayed(Duration(milliseconds: widget.delay), () {
          if (mounted) _c.forward();
        });
      } else {
        _c.forward();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final anim = CurvedAnimation(parent: _c, curve: Curves.easeOutCubic);
    return AnimatedBuilder(
      animation: anim,
      builder: (context, child) => Opacity(
        opacity: anim.value.clamp(0.0, 1.0),
        child: Transform.translate(
          offset: Offset(0, (1 - anim.value) * 18),
          child: child,
        ),
      ),
      child: widget.child,
    );
  }
}

// ---------------------------------------------------------------- bits
class Tag extends StatelessWidget {
  const Tag(this.label, {super.key, required this.lang, this.large = false});

  final String label;
  final String lang;
  final bool large;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: large ? 12 : 9, vertical: large ? 7 : 4),
      decoration: BoxDecoration(
        color: const Color(0x08FFFFFF),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: large ? kLineStrong : kLine),
      ),
      child: Text(
        label,
        style: tx(
          lang: lang,
          size: large ? 12.5 : 11,
          mono: !large,
          color: large ? kText : kMuted,
        ),
      ),
    );
  }
}

class Rule extends StatelessWidget {
  const Rule({super.key, this.color = kLine});
  final Color color;

  @override
  Widget build(BuildContext context) =>
      Container(height: 1, color: color);
}

class SectionHead extends StatelessWidget {
  const SectionHead({
    super.key,
    required this.index,
    required this.label,
    required this.title,
    this.sub,
    required this.lang,
  });

  final String index;
  final T label;
  final T title;
  final T? sub;
  final String lang;

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$index / ${label(lang)}',
          style: tx(lang: lang, size: 11.5, mono: true, color: kAccent, spacing: 1.8),
        ),
        const SizedBox(height: 14),
        Text(
          title(lang),
          style: tx(
            lang: lang,
            size: isMid(w) ? (isWide(w) ? 40 : 32) : 27,
            weight: 600,
            display: true,
            height: 1.08,
          ),
        ),
        if (sub != null) ...[
          const SizedBox(height: 14),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: Text(
              sub!(lang),
              style: tx(lang: lang, size: 15.5, color: kMuted, height: 1.6),
            ),
          ),
        ],
      ],
    );
  }
}

// ---------------------------------------------------------------- buttons
class Btn extends StatefulWidget {
  const Btn({
    super.key,
    required this.label,
    required this.lang,
    this.onTap,
    this.primary = false,
    this.small = false,
  });

  final String label;
  final String lang;
  final VoidCallback? onTap;
  final bool primary;
  final bool small;

  @override
  State<Btn> createState() => _BtnState();
}

class _BtnState extends State<Btn> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final primary = widget.primary;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          transform: Matrix4.translationValues(0, _hover ? -2 : 0, 0),
          padding: EdgeInsets.symmetric(
            horizontal: widget.small ? 16 : 24,
            vertical: widget.small ? 10 : 14,
          ),
          decoration: BoxDecoration(
            color: primary
                ? kAccent
                : (_hover ? const Color(0x0DFFFFFF) : const Color(0x05FFFFFF)),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: primary
                  ? kAccent
                  : (_hover ? const Color(0x57FFFFFF) : kLineStrong),
            ),
            boxShadow: primary && _hover
                ? [
                    BoxShadow(
                      color: kAccent.withValues(alpha: 0.35),
                      blurRadius: 34,
                      offset: const Offset(0, 12),
                    )
                  ]
                : null,
          ),
          child: Text(
            widget.label,
            style: tx(
              lang: widget.lang,
              size: widget.small ? 13 : 14.5,
              weight: primary ? 600 : 500,
              color: primary ? kInk : kText,
              height: 1.1,
            ),
          ),
        ),
      ),
    );
  }
}

class TextLink extends StatefulWidget {
  const TextLink({
    super.key,
    required this.label,
    required this.lang,
    this.onTap,
    this.size = 14,
    this.arrow = false,
    this.color = kMuted,
  });

  final String label;
  final String lang;
  final VoidCallback? onTap;
  final double size;
  final bool arrow;
  final Color color;

  @override
  State<TextLink> createState() => _TextLinkState();
}

class _TextLinkState extends State<TextLink> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.only(bottom: 5),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: _hover ? kAccent : kLine,
                width: 1,
              ),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.label,
                style: tx(
                  lang: widget.lang,
                  size: widget.size,
                  color: _hover ? kAccent : widget.color,
                  weight: 500,
                ),
              ),
              if (widget.arrow) ...[
                const SizedBox(width: 8),
                Text(
                  '↗',
                  style: tx(
                    lang: widget.lang,
                    size: widget.size,
                    color: _hover ? kAccent : widget.color,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------- marquee
class Marquee extends StatefulWidget {
  const Marquee({super.key, required this.items, required this.lang});

  final List<String> items;
  final String lang;

  @override
  State<Marquee> createState() => _MarqueeState();
}

class _MarqueeState extends State<Marquee> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 46),
  )..repeat();
  final GlobalKey _key = GlobalKey();
  double _unit = 0;

  Widget _copy(bool keyed) {
    final children = <Widget>[];
    for (var i = 0; i < widget.items.length; i++) {
      children.add(Text(
        widget.items[i],
        style: tx(lang: widget.lang, size: 15, display: true, color: const Color(0xB8F1F2F6)),
      ));
      children.add(Padding(
        padding: const EdgeInsets.symmetric(horizontal: 22),
        child: Text('✳', style: tx(lang: widget.lang, size: 10, color: kAccent)),
      ));
    }
    return Row(
      key: keyed ? _key : null,
      mainAxisSize: MainAxisSize.min,
      children: children,
    );
  }

  void _measure() {
    final box = _key.currentContext?.findRenderObject();
    if (box is RenderBox && box.hasSize && box.size.width > 1 && _unit == 0) {
      setState(() => _unit = box.size.width);
    }
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
    return ClipRect(
      child: Container(
        height: 58,
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: kLine), bottom: BorderSide(color: kLine)),
          color: Color(0x04FFFFFF),
        ),
        child: OverflowBox(
          alignment: AlignmentDirectional.centerStart,
          maxWidth: double.infinity,
          child: AnimatedBuilder(
            animation: _c,
            builder: (context, _) {
              final dx = _unit == 0 ? 0.0 : -(_unit * _c.value);
              return Transform.translate(
                offset: Offset(dx, 0),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [_copy(true), _copy(false), _copy(false)],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------- glow
class Glow extends StatelessWidget {
  const Glow({
    super.key,
    required this.colors,
    this.stops,
    this.radius = 0.7,
  });

  final List<Color> colors;
  final List<double>? stops;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            radius: radius,
            colors: colors,
            stops: stops,
          ),
        ),
      ),
    );
  }
}
