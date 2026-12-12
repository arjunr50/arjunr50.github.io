import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../../../shared/components/app_icon.dart';
import '../../domain/entities/personal.dart';
import '../components/contact_item.dart';
import '../components/section_header.dart';
import '../components/social_links.dart';
import '../portfolio_section.dart';

class ContactSection extends StatelessComponent {
  const ContactSection({required this.personal, super.key});

  final Personal personal;

  @override
  Component build(BuildContext context) {
    return section(id: PortfolioSection.contact.id, classes: 'section', [
      const SectionHeader(section: PortfolioSection.contact, title: 'Contact'),
      div(classes: 'card contact-card', [
        p(classes: 'section__lead', [.text(personal.contactMessage)]),
        ul(classes: 'contact-list', [
          if (personal.email.isNotEmpty)
            ContactItem(
              icon: AppIconData.mail,
              value: personal.email,
              accent: ContactAccent.blue,
              href: 'mailto:${personal.email}',
            ),
          if (personal.location.isNotEmpty)
            ContactItem(icon: AppIconData.mapPin, value: personal.location.join(', '), accent: ContactAccent.green),
          if (personal.phone.isNotEmpty)
            ContactItem(
              icon: AppIconData.phone,
              value: personal.phone,
              accent: ContactAccent.orange,
              href: 'tel:${personal.phone.replaceAll(' ', '')}',
            ),
        ]),
        div(classes: 'contact-card__actions', [
          if (personal.email.isNotEmpty)
            a(href: 'mailto:${personal.email}', classes: 'button button--primary', [
              AppIcon(AppIconData.mail, size: 18),
              .text('Say hello'),
            ]),
          SocialLinks(personal: personal),
        ]),
      ]),
    ]);
  }
}
