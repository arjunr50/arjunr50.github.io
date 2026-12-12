import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../../../shared/components/app_icon.dart';

enum ContactAccent { blue, green, orange }

class ContactItem extends StatelessComponent {
  const ContactItem({required this.icon, required this.value, required this.accent, this.href, super.key});

  final AppIconData icon;
  final String value;
  final ContactAccent accent;
  final String? href;

  @override
  Component build(BuildContext context) {
    final classes = 'contact-item contact-item--${accent.name}';
    final content = [
      span(classes: 'contact-item__icon', [AppIcon(icon, size: 18)]),
      span(classes: 'contact-item__value', [.text(value)]),
    ];

    final link = href;
    return li([
      if (link != null) a(href: link, classes: classes, content) else div(classes: classes, content),
    ]);
  }
}
