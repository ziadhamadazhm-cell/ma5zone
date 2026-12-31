import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class DashboardSummaryCard extends StatelessWidget {
  final String title;
  final String? value;
  final String? subtitle;

  final IconData icon;
  final IconData backgroundIcon;
  final Gradient gradient;

  final VoidCallback? onTap;

  final bool isShortcut;

  const DashboardSummaryCard({
    super.key,
    required this.title,
    this.value,
    this.subtitle,
    required this.icon,
    required this.backgroundIcon,
    required this.gradient,
    this.onTap,
    this.isShortcut = false,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Ink(
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.10),
              blurRadius: 15,
              offset: const Offset(0, 7),
            ),
          ],
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(30),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: Stack(
              children: [
                // Background Icon
                if (!isShortcut)
                  Positioned(
                    left: -15,
                    top: 10,
                    child: Icon(
                      backgroundIcon,
                      size: 125,
                      color: Colors.white.withValues(alpha: 0.07),
                    ),
                  ),

                Padding(
                  padding: const EdgeInsets.all(10),
                  child: isShortcut
                      ? _buildShortcutContent()
                      : _buildSummaryContent(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Normal Dashboard Card
  Widget _buildSummaryContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildIcon(),

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),

            const Gap(10),

            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                value ?? '',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),

            const Gap(5),

            Text(
              subtitle ?? '',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.75),
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // Shortcut Card
  Widget _buildShortcutContent() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Spacer(),

          Icon(icon, size: 42, color: Colors.white),

          const Gap(15),

          Text(
            title,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),

          const Gap(5),

          Text(
            subtitle ?? '',
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.75),
              fontSize: 12,
            ),
          ),

          const Spacer(),
        ],
      ),
    );
  }

  Widget _buildIcon() {
    return Container(
      height: 48,
      width: 48,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: Colors.white, size: 27),
    );
  }
}
