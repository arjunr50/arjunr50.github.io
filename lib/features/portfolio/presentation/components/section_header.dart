import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../portfolio_section.dart';

class SectionHeader extends StatelessComponent {
  const SectionHeader({required this.section, required this.title, super.key});

  final PortfolioSection section;
  final String title;

  @override
  Component build(BuildContext context) {
    final number = section.index.toString().padLeft(2, '0');

    return div(classes: 'section-header', [
      span(classes: 'section-header__eyebrow', [.text('$number · ${section.label}')]),
      h2(classes: 'section-header__title', [.text(title)]),
    ]);
  }
}
