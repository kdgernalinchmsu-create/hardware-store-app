import 'package:flutter/material.dart';

enum HardwareButtonType {
  primary,
  secondary,
  danger,
  success,
}

class HardwareButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final IconData? icon;
  final HardwareButtonType type;
  final bool isLoading;
  final double? width;
  final double? height;

  const HardwareButton({
    super.key,
    required this.text,
    this.onPressed,
    this.icon,
    this.type = HardwareButtonType.primary,
    this.isLoading = false,
    this.width,
    this.height,
  });

  Color _getBackgroundColor() {
    switch (type) {
      case HardwareButtonType.primary:
        return Colors.orange;
      case HardwareButtonType.secondary:
        return Colors.grey.shade600;
      case HardwareButtonType.danger:
        return Colors.red;
      case HardwareButtonType.success:
        return Colors.green;
    }
  }

  Color _getTextColor() {
    return Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height ?? 48,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: _getBackgroundColor(),
          foregroundColor: _getTextColor(),
          disabledBackgroundColor: Colors.grey.shade300,
          disabledForegroundColor: Colors.grey.shade600,
          elevation: 2,
          shadowColor: Color.fromARGB(77, _getBackgroundColor().red, _getBackgroundColor().green, _getBackgroundColor().blue),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
        child: isLoading
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: 16),
                    const SizedBox(width: 6),
                  ],
                  Flexible(
                    child: Text(
                      text,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
