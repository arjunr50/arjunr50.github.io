import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../domain/entities/technology.dart';
import '../components/section_header.dart';
import '../components/skill_card.dart';
import '../portfolio_section.dart';

class SkillsSection extends StatelessComponent {
  const SkillsSection({required this.technologies, super.key});

  final List<Technology> technologies;

  @override
  Component build(BuildContext context) {
    return section(id: PortfolioSection.skills.id, classes: 'section', [
      const SectionHeader(section: PortfolioSection.skills, title: 'Technical Skills'),
      ul(classes: 'skills-grid', [
        for (final technology in technologies) SkillCard(technology: technology),
      ]),
    ]);
  }
}
