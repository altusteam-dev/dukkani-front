import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import 'scan_colors.dart';

/// Header over the camera: back, title and the flash button. The
/// design only has the flash in its off state; on, it turns yellow.
class ScanHeader extends StatefulWidget {
  const ScanHeader({
    super.key,
    required this.title,
    required this.titleSize,
    required this.onBack,
  });

  final String title;
  final double titleSize;
  final VoidCallback onBack;

  @override
  State<ScanHeader> createState() => _ScanHeaderState();
}

class _ScanHeaderState extends State<ScanHeader> {
  bool _flash = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 8,
      children: [
        Semantics(
          label: 'رجوع',
          child: TapSurface(
            color: ScanColors.control,
            radius: 14,
            onTap: widget.onBack,
            child: const SizedBox.square(
              dimension: 44,
              child: Center(
                child: AppIcon(
                  AppIcons.back,
                  size: 22,
                  color: ScanColors.onControl,
                ),
              ),
            ),
          ),
        ),
        Expanded(
          child: Semantics(
            header: true,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                widget.title,
                style: AppText.black(
                  widget.titleSize,
                  line: 44,
                  color: ScanColors.onControl,
                ),
              ),
            ),
          ),
        ),
        Semantics(
          button: true,
          toggled: _flash,
          child: TapSurface(
            color: ScanColors.control,
            radius: 14,
            onTap: () => setState(() => _flash = !_flash),
            child: SizedBox(
              width: 88,
              height: 44,
              child: Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsetsDirectional.only(start: 10),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          'فلاش',
                          style: AppText.regular(
                            12,
                            line: 20,
                            color: ScanColors.onControl,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 2),
                  AppIcon(
                    AppIcons.flash,
                    size: 22,
                    color: _flash ? ScanColors.accent : ScanColors.onControl,
                  ),
                  const SizedBox(width: 11),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
