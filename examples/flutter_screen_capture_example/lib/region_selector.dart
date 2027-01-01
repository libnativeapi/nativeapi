import 'package:dazzui_host/dazzui_host.dart';
import 'package:nativeapi_flutter/nativeapi_flutter.dart' show RegionAction;

/// Example toolbar presentation for `RegionSelectionOverlay` using FluentIcons.
class RegionSelectionToolbar extends StatelessWidget {
  const RegionSelectionToolbar({
    super.key,
    required this.onConfirm,
    required this.onCancel,
  });

  final void Function(RegionAction action) onConfirm;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) => Container(
    height: 40,
    padding: const EdgeInsets.symmetric(horizontal: 6),
    decoration: BoxDecoration(
      color: const Color(0xEB18181B),
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: const Color(0x33FFFFFF)),
      boxShadow: const [
        BoxShadow(
          color: Color(0x55000000),
          blurRadius: 12,
          offset: Offset(0, 4),
        ),
      ],
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _ToolbarButton(
          icon: FluentIcons.copy_24_regular,
          label: 'Copy',
          onTap: () => onConfirm(RegionAction.copy),
        ),
        _ToolbarButton(
          icon: FluentIcons.save_24_regular,
          label: 'Save',
          onTap: () => onConfirm(RegionAction.save),
        ),
        _ToolbarButton(
          icon: FluentIcons.checkmark_24_regular,
          label: 'Done',
          accent: true,
          onTap: () => onConfirm(RegionAction.done),
        ),
        const SizedBox(width: 2),
        _ToolbarButton(icon: FluentIcons.dismiss_24_regular, onTap: onCancel),
      ],
    ),
  );
}

class _ToolbarButton extends StatelessWidget {
  const _ToolbarButton({
    required this.icon,
    required this.onTap,
    this.label,
    this.accent = false,
  });

  final IconData icon;
  final String? label;
  final bool accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: MouseRegion(
      cursor: SystemMouseCursors.click,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: label != null ? 8 : 6,
          vertical: 6,
        ),
        decoration: BoxDecoration(
          color: accent ? const Color(0xFF2563EB) : const Color(0x00000000),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 15, color: const Color(0xFFFFFFFF)),
            if (label != null) ...[
              const SizedBox(width: 4),
              Text(
                label!,
                style: const TextStyle(
                  color: Color(0xFFFFFFFF),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ],
        ),
      ),
    ),
  );
}
