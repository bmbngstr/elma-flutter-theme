// Komponen siap pakai ELMA. Semua dibangun di atas SoftSurface, sehingga
// kilap, gradasi, dan bayangan cukup diatur di satu tempat.

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Dasar gaya soft 3D: gradasi, bayangan, dan garis kilap tipis di tepi atas.
class SoftSurface extends StatelessWidget {
  const SoftSurface({
    super.key,
    required this.child,
    this.gradient = ElmaGradients.card,
    this.shadows = ElmaShadows.card,
    this.radius = ElmaRadius.card,
    this.padding = EdgeInsets.zero,
    this.constraints,
    this.highlight = const Color(0xE6FFFFFF),
    this.onTap,
  });

  final Widget child;
  final Gradient gradient;
  final List<BoxShadow> shadows;
  final double radius;
  final EdgeInsetsGeometry padding;
  final BoxConstraints? constraints;
  final Color highlight;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(radius);
    return Container(
      constraints: constraints,
      decoration: BoxDecoration(gradient: gradient, borderRadius: borderRadius, boxShadow: shadows),
      child: CustomPaint(
        foregroundPainter: _TopEdgePainter(radius: radius, color: highlight),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: onTap,
            borderRadius: borderRadius,
            child: Padding(padding: padding, child: child),
          ),
        ),
      ),
    );
  }
}

/// Flutter tidak punya bayangan "inset" seperti CSS, jadi kilapnya digambar.
class _TopEdgePainter extends CustomPainter {
  const _TopEdgePainter({required this.radius, required this.color});

  final double radius;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final rect = (Offset.zero & size).deflate(0.5);
    // Kilap memudar dalam 14 px pertama, berapa pun tinggi kartunya.
    final fade = Rect.fromLTWH(0, 0, size.width, 14);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [color, color.withAlpha(0)],
      ).createShader(fade);
    canvas.drawRRect(RRect.fromRectAndRadius(rect, Radius.circular(radius)), paint);
  }

  @override
  bool shouldRepaint(_TopEdgePainter old) => old.radius != radius || old.color != color;
}

/// Latar gradasi halaman. Bungkus isi Scaffold.body dengan ini.
class ElmaBackground extends StatelessWidget {
  const ElmaBackground({super.key, required this.child, this.crisis = false});

  final Widget child;
  final bool crisis;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: crisis
          ? const BoxDecoration(color: ElmaColors.crisisBackground)
          : const BoxDecoration(gradient: ElmaGradients.page),
      child: SizedBox.expand(child: child),
    );
  }
}

/// Kartu putih.
class ElmaCard extends StatelessWidget {
  const ElmaCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.radius = ElmaRadius.card,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) =>
      SoftSurface(radius: radius, padding: padding, onTap: onTap, child: child);
}

/// Kartu hijau utama. Cukup satu di tiap layar.
class ElmaHeroCard extends StatelessWidget {
  const ElmaHeroCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return SoftSurface(
      gradient: ElmaGradients.hero,
      shadows: ElmaShadows.hero,
      radius: ElmaRadius.hero,
      highlight: const Color(0x2EFFFFFF),
      padding: padding,
      onTap: onTap,
      child: DefaultTextStyle.merge(style: const TextStyle(color: Colors.white), child: child),
    );
  }
}

enum ElmaButtonKind { primary, soft, white, crisis }

/// Tombol. Di dalam Row, bungkus dengan Expanded atau pakai expand: false.
class ElmaButton extends StatelessWidget {
  const ElmaButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.kind = ElmaButtonKind.primary,
    this.icon,
    this.minHeight = 56,
    this.expand = true,
    this.loading = false,
  });

  final String label;

  /// Isi null untuk menonaktifkan tombol.
  final VoidCallback? onPressed;
  final ElmaButtonKind kind;
  final IconData? icon;
  final double minHeight;
  final bool expand;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final (Gradient gradient, List<BoxShadow> shadows, Color color, Color highlight) = switch (kind) {
      ElmaButtonKind.primary => (
          ElmaGradients.primaryButton,
          ElmaShadows.primaryButton,
          Colors.white,
          const Color(0x38FFFFFF),
        ),
      ElmaButtonKind.crisis => (
          ElmaGradients.crisisButton,
          ElmaShadows.crisisButton,
          Colors.white,
          const Color(0x38FFFFFF),
        ),
      ElmaButtonKind.soft => (
          ElmaGradients.greenTint,
          ElmaShadows.softButton,
          ElmaColors.green,
          const Color(0xCCFFFFFF),
        ),
      ElmaButtonKind.white => (
          ElmaGradients.card,
          ElmaShadows.card,
          ElmaColors.green,
          const Color(0xE6FFFFFF),
        ),
    };
    final enabled = onPressed != null && !loading;

    final content = loading
        ? SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(strokeWidth: 2.5, color: color),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[Icon(icon, size: 20, color: color), const SizedBox(width: 8)],
              Flexible(
                child: Text(
                  label,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(color: color),
                ),
              ),
            ],
          );

    return Semantics(
      button: true,
      enabled: enabled,
      label: loading ? '$label, sedang diproses' : null,
      child: Opacity(
        opacity: onPressed == null ? 0.5 : 1,
        child: SoftSurface(
          gradient: gradient,
          shadows: enabled ? shadows : ElmaShadows.none,
          radius: ElmaRadius.button,
          highlight: highlight,
          constraints: BoxConstraints(minHeight: minHeight),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          onTap: enabled ? onPressed : null,
          child: Center(heightFactor: 1, widthFactor: expand ? null : 1, child: content),
        ),
      ),
    );
  }
}

enum ElmaTint { green, yellow, red }

/// Kotak ikon berwarna lembut.
class ElmaIconTile extends StatelessWidget {
  const ElmaIconTile(this.icon, {super.key, this.tint = ElmaTint.green, this.size = 44});

  final IconData icon;
  final ElmaTint tint;
  final double size;

  @override
  Widget build(BuildContext context) {
    final (Gradient gradient, Color color) = switch (tint) {
      ElmaTint.green => (ElmaGradients.greenTint, ElmaColors.green),
      ElmaTint.yellow => (ElmaGradients.yellowTint, ElmaColors.yellowIcon),
      ElmaTint.red => (ElmaGradients.redTint, ElmaColors.redIcon),
    };
    return SizedBox.square(
      dimension: size,
      child: SoftSurface(
        gradient: gradient,
        shadows: ElmaShadows.none,
        radius: ElmaRadius.tile,
        highlight: const Color(0xCCFFFFFF),
        child: Center(child: Icon(icon, size: size * 0.5, color: color)),
      ),
    );
  }
}

enum ElmaTagKind { green, yellow, red, neutral, highlight }

/// Label kecil berbentuk pil, misalnya "Terindikasi".
class ElmaTag extends StatelessWidget {
  const ElmaTag(this.text, {super.key, this.kind = ElmaTagKind.green});

  final String text;
  final ElmaTagKind kind;

  @override
  Widget build(BuildContext context) {
    final (Color background, Color color) = switch (kind) {
      ElmaTagKind.green => (ElmaColors.greenSoft, ElmaColors.green),
      ElmaTagKind.yellow => (ElmaColors.yellowSoft, ElmaColors.onYellowSoft),
      ElmaTagKind.red => (ElmaColors.redSoft, ElmaColors.onRedSoft),
      ElmaTagKind.neutral => (ElmaColors.neutralSoft, ElmaColors.textSecondary),
      ElmaTagKind.highlight => (ElmaColors.yellow, ElmaColors.ink),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: background,
        gradient: kind == ElmaTagKind.highlight ? ElmaGradients.yellowPill : null,
        borderRadius: BorderRadius.circular(ElmaRadius.pill),
      ),
      child: Text(text, style: Theme.of(context).textTheme.labelSmall?.copyWith(color: color)),
    );
  }
}

/// Tombol filter, misalnya "Semua" dan "Kecemasan".
class ElmaFilterChip extends StatelessWidget {
  const ElmaFilterChip({super.key, required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: SoftSurface(
        gradient: selected ? ElmaGradients.primaryButton : ElmaGradients.card,
        shadows: selected ? ElmaShadows.primaryButton : ElmaShadows.card,
        radius: ElmaRadius.pill,
        highlight: selected ? const Color(0x38FFFFFF) : const Color(0xE6FFFFFF),
        constraints: const BoxConstraints(minHeight: 44),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        onTap: onTap,
        child: Center(
          widthFactor: 1,
          heightFactor: 1,
          child: Text(
            label,
            style: Theme.of(context)
                .textTheme
                .labelMedium
                ?.copyWith(color: selected ? Colors.white : ElmaColors.ink),
          ),
        ),
      ),
    );
  }
}

/// Bilah atas dengan tombol kembali.
class ElmaTopBar extends StatelessWidget {
  const ElmaTopBar({super.key, required this.title, this.subtitle, this.trailing, this.onBack});

  final String title;
  final String? subtitle;
  final Widget? trailing;

  /// Bawaannya kembali ke halaman sebelumnya.
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Row(
      children: [
        Semantics(
          button: true,
          label: 'Kembali',
          child: SizedBox.square(
            dimension: 44,
            child: SoftSurface(
              radius: ElmaRadius.tile,
              onTap: onBack ?? () => Navigator.maybePop(context),
              child: const Center(child: Icon(Icons.chevron_left_rounded, color: ElmaColors.ink)),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: text.titleLarge),
              if (subtitle != null) Text(subtitle!, style: text.bodySmall),
            ],
          ),
        ),
        if (trailing != null) trailing!,
      ],
    );
  }
}

/// Kolom isian dengan label di atasnya.
class ElmaTextField extends StatelessWidget {
  const ElmaTextField({
    super.key,
    required this.label,
    this.controller,
    this.hint,
    this.icon,
    this.suffix,
    this.obscureText = false,
    this.keyboardType,
    this.maxLines = 1,
    this.validator,
  });

  final String label;
  final TextEditingController? controller;
  final String? hint;
  final IconData? icon;
  final Widget? suffix;
  final bool obscureText;
  final TextInputType? keyboardType;
  final int maxLines;
  final FormFieldValidator<String>? validator;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ExcludeSemantics(child: Text(label, style: text.labelMedium)),
        const SizedBox(height: 6),
        Semantics(
          label: label,
          child: TextFormField(
            controller: controller,
            obscureText: obscureText,
            keyboardType: keyboardType,
            maxLines: maxLines,
            validator: validator,
            style: text.bodyLarge,
            decoration: InputDecoration(
              hintText: hint,
              prefixIcon: icon == null ? null : Icon(icon, size: 20),
              suffixIcon: suffix,
            ),
          ),
        ),
      ],
    );
  }
}

/// Kartu skor kecemasan atau stres di layar hasil.
///
/// Sesuai aturan ELMA, kecemasan dan stres hanya "Terindikasi" atau
/// "Tidak terindikasi". Tingkat ringan/sedang/berat hanya untuk depresi.
/// Nilai [indicated] diambil dari backend, jangan dihitung ulang di sini.
class ElmaScoreCard extends StatelessWidget {
  const ElmaScoreCard({
    super.key,
    required this.label,
    required this.score,
    required this.indicated,
    this.maxScore = 10,
  });

  final String label;
  final int score;
  final int maxScore;
  final bool indicated;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return ElmaCard(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: text.bodySmall),
          const SizedBox(height: 6),
          Text.rich(
            TextSpan(
              text: '$score',
              style: text.headlineMedium,
              children: [TextSpan(text: '/$maxScore', style: text.bodySmall)],
            ),
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: LinearProgressIndicator(
              value: (score / maxScore).clamp(0.0, 1.0).toDouble(),
              minHeight: 6,
              backgroundColor: ElmaColors.track,
              color: indicated ? ElmaColors.indicator : ElmaColors.green,
            ),
          ),
          const SizedBox(height: 8),
          ElmaTag(
            indicated ? 'Terindikasi' : 'Tidak terindikasi',
            kind: indicated ? ElmaTagKind.yellow : ElmaTagKind.green,
          ),
        ],
      ),
    );
  }
}

/// Pita bantuan darurat. [onTap] membuka layar krisis.
class ElmaCrisisBanner extends StatelessWidget {
  const ElmaCrisisBanner({
    super.key,
    required this.onTap,
    this.text = 'Butuh bantuan segera? 119 ext 8',
  });

  final VoidCallback onTap;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: Material(
        color: ElmaColors.redSoft,
        borderRadius: BorderRadius.circular(ElmaRadius.button),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(ElmaRadius.button),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
            child: Row(
              children: [
                const Icon(Icons.phone_in_talk_rounded, size: 20, color: ElmaColors.redIcon),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    text,
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(fontWeight: FontWeight.w500, color: ElmaColors.onRedSoft),
                  ),
                ),
                const Icon(Icons.chevron_right_rounded, size: 20, color: ElmaColors.redIcon),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Navigasi bawah: Beranda, Skrining, Chat, Profil.
class ElmaBottomNav extends StatelessWidget {
  const ElmaBottomNav({super.key, required this.currentIndex, required this.onChanged});

  final int currentIndex;
  final ValueChanged<int> onChanged;

  static const List<(IconData, String)> _items = [
    (Icons.home_outlined, 'Beranda'),
    (Icons.assignment_outlined, 'Skrining'),
    (Icons.chat_bubble_outline_rounded, 'Chat'),
    (Icons.person_outline_rounded, 'Profil'),
  ];

  @override
  Widget build(BuildContext context) {
    const shape = BorderRadius.vertical(top: Radius.circular(ElmaRadius.hero));
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: ElmaColors.surface,
        borderRadius: shape,
        boxShadow: ElmaShadows.bottomNav,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: SafeArea(
          top: false,
          child: Row(
            children: [
              for (final (index, (icon, label)) in _items.indexed)
                Expanded(child: _item(context, index, icon, label)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _item(BuildContext context, int index, IconData icon, String label) {
    final selected = index == currentIndex;
    final color = selected ? ElmaColors.green : ElmaColors.textSecondary;
    return Semantics(
      button: true,
      selected: selected,
      child: InkResponse(
        onTap: () => onChanged(index),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 24, color: color),
              const SizedBox(height: 4),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      fontSize: 12,
                      color: color,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Maskot ELMA. Tanpa [semanticLabel], pembaca layar melewatinya.
class ElmaMascot extends StatelessWidget {
  const ElmaMascot({super.key, this.size = 72, this.semanticLabel});

  final double size;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/elma-mark-3d.png',
      width: size,
      height: size,
      semanticLabel: semanticLabel,
      excludeFromSemantics: semanticLabel == null,
    );
  }
}
