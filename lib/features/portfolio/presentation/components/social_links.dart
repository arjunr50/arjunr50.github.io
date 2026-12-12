import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../../../shared/components/app_icon.dart';
import '../../domain/entities/personal.dart';

class SocialLinks extends StatelessComponent {
  const SocialLinks({required this.personal, super.key});

  final Personal personal;

  @override
  Component build(BuildContext context) {
    return div(classes: 'social-links', [
      if (personal.linkedinUrl.isNotEmpty) _link(personal.linkedinUrl, 'LinkedIn', AppIconData.linkedin),
      if (personal.githubUrl.isNotEmpty) _link(personal.githubUrl, 'GitHub', AppIconData.github),
    ]);
  }

  Component _link(String url, String label, AppIconData icon) {
    return a(
      href: url,
      target: Target.blank,
      classes: 'social-links__item',
      attributes: {'rel': 'noopener', 'aria-label': label},
      [AppIcon(icon)],
    );
  }
}
