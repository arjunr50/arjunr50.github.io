import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../domain/entities/project.dart';
import '../components/project_card.dart';
import '../components/section_header.dart';
import '../portfolio_section.dart';

class ProjectsSection extends StatelessComponent {
  const ProjectsSection({required this.projects, super.key});

  final List<Project> projects;

  @override
  Component build(BuildContext context) {
    return section(id: PortfolioSection.projects.id, classes: 'section', [
      const SectionHeader(section: PortfolioSection.projects, title: 'Featured Projects'),
      ul(classes: 'projects-grid', [
        for (final project in projects.reversed) ProjectCard(project: project),
      ]),
    ]);
  }
}
