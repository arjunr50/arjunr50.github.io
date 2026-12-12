import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../domain/entities/technology.dart';

class SkillCard extends StatelessComponent {
  const SkillCard({required this.technology, super.key});

  final Technology technology;

  @override
  Component build(BuildContext context) {
    final iconSvg = technology.iconSvg;

    return li(
      classes: 'card skill-card',
      attributes: {'title': technology.category, 'data-skill': technology.name.toLowerCase()},
      [
        if (iconSvg != null)
          span(classes: 'skill-card__icon', attributes: {'aria-hidden': 'true'}, [RawText(iconSvg)])
        else
          img(src: technology.iconUrl, alt: '', width: 40, height: 40, loading: MediaLoading.lazy),
        span(classes: 'skill-card__name', [.text(technology.name)]),
      ],
    );
  }
}
