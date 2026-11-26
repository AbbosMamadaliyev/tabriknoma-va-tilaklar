import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tabriklar/assets/constants/app_images.dart';
import 'package:tabriklar/assets/themes/theme.dart';
import 'package:tabriklar/core/ui/app_ui.dart';
import 'package:tabriklar/generated/locale_keys.g.dart';
import 'package:tabriklar/utils/analytics_service.dart';
import 'package:url_launcher/url_launcher.dart';

/// Promo banner for nomalar.uz (online wedding invitations).
/// Tapping it opens the site in the external browser.
class NomalarBanner extends StatelessWidget {
  const NomalarBanner({super.key});

  static final Uri _siteUri = Uri.parse('https://nomalar.uz');

  /// Source image is 2000×1050.
  static const double _aspectRatio = 2000 / 1050;

  Future<void> _openSite() async {
    HapticFeedback.lightImpact();
    AnalyticsService.logEvent(name: AnalyticsKeys.nomalarBannerClick);

    final opened = await launchUrl(_siteUri, mode: LaunchMode.externalApplication);
    if (!opened) {
      await launchUrl(_siteUri);
    }
  }

  @override
  Widget build(BuildContext context) {
    final title = LocaleKeys.online_invitations.tr();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionLabel(title),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpace.l),
          child: Semantics(
            button: true,
            link: true,
            label: '$title — nomalar.uz',
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.card),
              child: AspectRatio(
                aspectRatio: _aspectRatio,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final width = constraints.maxWidth;
                    final height = constraints.maxHeight;
                    final arrowSize = (height * 0.24).clamp(36.0, 52.0);
                    final cacheWidth = (width * MediaQuery.devicePixelRatioOf(context)).round();

                    return Stack(
                      children: [
                        Positioned.fill(
                          child: Image.asset(
                            AppImages.nomalarBanner,
                            fit: BoxFit.cover,
                            cacheWidth: cacheWidth,
                            excludeFromSemantics: true,
                          ),
                        ),
                        // Right side, below the vertical center — clear of the banner text.
                        Positioned(
                          left: width * 0.9 - arrowSize / 2,
                          top: height * 0.82 - arrowSize / 2,
                          child: _ArrowCircle(size: arrowSize),
                        ),
                        Positioned.fill(
                          child: Material(
                            type: MaterialType.transparency,
                            child: InkWell(
                              onTap: _openSite,
                              splashColor: Colors.white24,
                              highlightColor: Colors.white10,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ArrowCircle extends StatelessWidget {
  const _ArrowCircle({required this.size});

  final double size;

  /// Matches the cream lettering on the banner image.
  static const _cream = Color(0xffF6F0E6);
  static const _espresso = Color(0xff2A211B);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: _cream,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Icon(Icons.arrow_forward_rounded, color: _espresso, size: size * 0.52),
    );
  }
}
