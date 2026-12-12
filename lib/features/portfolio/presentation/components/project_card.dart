import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../../../shared/components/app_icon.dart';
import '../../domain/entities/project.dart';

class ProjectCard extends StatelessComponent {
  const ProjectCard({required this.project, super.key});

  final Project project;

  @override
  Component build(BuildContext context) {
    final content = [_cover(), _body()];

    return li(classes: 'project-card', [
      if (project.hasLink)
        a(
          href: project.url,
          target: Target.blank,
          classes: 'card project-card__inner',
          attributes: {'rel': 'noopener'},
          content,
        )
      else
        div(classes: 'card project-card__inner', content),
    ]);
  }

  Component _cover() {
    final imageUrl = project.coverImageUrl;
    return div(classes: 'project-card__cover', [
      if (imageUrl != null)
        img(src: imageUrl, alt: '${project.title} screenshot', width: 640, height: 360, loading: MediaLoading.lazy),
      if (project.category.isNotEmpty) span(classes: 'chip chip--glass project-card__category', [.text(project.category)]),
    ]);
  }

  Component _body() {
    return div(classes: 'project-card__body', [
      div(classes: 'project-card__header', [
        h3(classes: 'project-card__title', [.text(project.title)]),
        if (project.hasLink) span(classes: 'project-card__arrow', [AppIcon(AppIconData.arrowUpRight, size: 18)]),
      ]),
      p(classes: 'project-card__description', [.text(project.description)]),
      ul(classes: 'project-card__tech', attributes: {'aria-label': 'Tech stack'}, [
        for (final tech in project.techStack) li(classes: 'chip', [.text(tech)]),
      ]),
    ]);
  }
}
