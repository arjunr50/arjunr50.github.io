import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/section_header.dart';
import '../portfolio_section.dart';

class AboutSection extends StatelessComponent {
  const AboutSection({required this.about, super.key});

  final String about;

  @override
  Component build(BuildContext context) {
    return section(id: PortfolioSection.about.id, classes: 'section', [
      const SectionHeader(section: PortfolioSection.about, title: 'About Me'),
      p(classes: 'section__lead', [.text(about)]),
    ]);
  }
}
