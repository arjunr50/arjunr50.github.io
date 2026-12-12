import 'dart:convert';

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../../../core/utils/formatters.dart';
import '../../../../shared/components/app_icon.dart';
import '../../domain/entities/personal.dart';
import '../components/social_links.dart';
import '../components/stat_counter.dart';
import '../portfolio_section.dart';

class HeroSection extends StatelessComponent {
  const HeroSection({required this.personal, super.key});

  final Personal personal;

  @override
  Component build(BuildContext context) {
    return section(id: PortfolioSection.home.id, classes: 'section hero', [
      div(classes: 'hero__intro', [
        p(classes: 'hero__greeting', [
          img(src: '/images/hi.svg', alt: '', width: 22, height: 22),
          .text('Hello, I am'),
        ]),
        h1(classes: 'hero__name', [.text(personal.name)]),
        _rotatingTitle(),
        p(classes: 'hero__description', [.text(personal.description)]),
        div(classes: 'hero__actions', [
          a(href: PortfolioSection.contact.href, classes: 'button button--primary', [
            .text('Get in touch'),
            AppIcon(AppIconData.arrowRight, size: 18),
          ]),
          a(href: PortfolioSection.projects.href, classes: 'button button--ghost', [.text('View projects')]),
        ]),
        SocialLinks(personal: personal),
      ]),
      div(classes: 'hero__photo-frame', [
        img(
          src: '/images/profile.webp',
          alt: 'Photo of ${personal.name}',
          width: 280,
          height: 280,
          classes: 'hero__photo',
          attributes: {'fetchpriority': 'high'},
        ),
      ]),
      div(classes: 'hero__stats', [
        StatCounter(value: '${personal.projectCount}+', label: 'Projects', caption: 'Completed'),
        StatCounter(
          value: formatCompactNumber(personal.yearsOfExperience),
          label: 'Years of',
          caption: 'Experience',
        ),
      ]),
    ]);
  }

  Component _rotatingTitle() {
    final titles = personal.titles;
    return p(
      classes: 'hero__title',
      attributes: {'aria-label': titles.join(', ')},
      [
        span(
          classes: 'typewriter',
          attributes: {'aria-hidden': 'true', 'data-typewriter': jsonEncode(titles)},
          [.text(titles.isEmpty ? '' : titles.first)],
        ),
      ],
    );
  }
}
