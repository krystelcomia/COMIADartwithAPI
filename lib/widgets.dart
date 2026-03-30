import 'package:flutter/material.dart';
import 'theme.dart';

// ─── Glass Card ────────────────────────────────────────────────────────────
class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double radius;
  final Color? borderColor;

  const GlassCard({
    super.key,
    required this.child,
    this.padding,
    this.radius = 16,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: kGlass,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: borderColor ?? kBorder, width: 1),
      ),
      padding: padding ?? const EdgeInsets.all(20),
      child: child,
    );
  }
}

// ─── Accent Button ─────────────────────────────────────────────────────────
class AccentButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool fullWidth;
  final Color? color;

  const AccentButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.fullWidth = true,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    Widget btn = ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color ?? kAccent,
        minimumSize: fullWidth ? const Size(double.infinity, 52) : null,
        padding: fullWidth
            ? const EdgeInsets.symmetric(vertical: 16)
            : const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      ),
      onPressed: isLoading ? null : onPressed,
      child: isLoading
          ? const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(
                strokeWidth: 1.5,
                color: kTextPrimary,
              ),
            )
          : Text(label.toUpperCase()),
    );
    return fullWidth ? SizedBox(width: double.infinity, child: btn) : btn;
  }
}

// ─── Screen Header ─────────────────────────────────────────────────────────
class ScreenHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget? badge;

  const ScreenHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.badge,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: kTextPrimary,
                letterSpacing: -0.5,
                height: 1,
              ),
            ),
            if (badge != null) ...[
              const SizedBox(width: 10),
              badge!,
            ],
          ],
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 6),
          Text(
            subtitle!,
            style: const TextStyle(
              fontSize: 12,
              color: kTextMuted,
              letterSpacing: 1,
            ),
          ),
        ],
      ],
    );
  }
}

// ─── Glowing Dot Badge ─────────────────────────────────────────────────────
class GlowBadge extends StatelessWidget {
  final String label;

  const GlowBadge(this.label, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: kAccentGlow,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: kAccent.withOpacity(0.4)),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 11,
          color: kAccent,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

// ─── Section Label ─────────────────────────────────────────────────────────
class SectionLabel extends StatelessWidget {
  final String text;

  const SectionLabel(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text.toUpperCase(),
        style: const TextStyle(
          fontSize: 10,
          color: kTextMuted,
          letterSpacing: 2,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
