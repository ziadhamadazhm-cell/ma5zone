import 'package:flutter/material.dart';

enum SnackBarType { success, error, warning }

class CustomSnackBar_mobile {
  static void show({
    required BuildContext context,
    required String title,
    required String message,
    SnackBarType type = SnackBarType.success,
  }) {
    final overlay = Overlay.of(context, rootOverlay: true);

    late OverlayEntry entry;

    final Color color;
    final IconData icon;

    switch (type) {
      case SnackBarType.success:
        color = const Color(0xFF16A34A);
        icon = Icons.check_circle_outline_rounded;
        break;

      case SnackBarType.error:
        color = const Color(0xFFDB3022);
        icon = Icons.error_outline_rounded;
        break;

      case SnackBarType.warning:
        color = const Color(0xFFF59E0B);
        icon = Icons.warning_amber_rounded;
        break;
    }

    entry = OverlayEntry(
      builder: (context) {
        return Positioned(
          top: MediaQuery.of(context).padding.top + 15,
          left: 20,
          right: 20,
          child: Material(
            color: Colors.transparent,
            child: _SnackBarContent(
              title: title,
              message: message,
              color: color,
              icon: icon,
              onClose: () {
                if (entry.mounted) {
                  entry.remove();
                }
              },
            ),
          ),
        );
      },
    );

    overlay.insert(entry);

    Future.delayed(const Duration(seconds: 3), () {
      if (entry.mounted) {
        entry.remove();
      }
    });
  }
}

class _SnackBarContent extends StatelessWidget {
  final String title;
  final String message;
  final Color color;
  final IconData icon;
  final VoidCallback onClose;

  const _SnackBarContent({
    required this.title,
    required this.message,
    required this.color,
    required this.icon,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF07131F),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color, width: 1.3),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 28),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  message,
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),

          IconButton(
            onPressed: onClose,
            icon: const Icon(Icons.close, color: Colors.white70),
          ),
        ],
      ),
    );
  }
}
