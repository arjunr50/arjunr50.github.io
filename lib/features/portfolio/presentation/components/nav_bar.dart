import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../../../shared/components/app_icon.dart';
import '../portfolio_section.dart';

class NavBar extends StatelessComponent {
  const NavBar({super.key});

  @override
  Component build(BuildContext context) {
    return header(classes: 'nav-bar', [
      a(href: PortfolioSection.home.href, classes: 'nav-bar__logo', attributes: {'aria-label': 'Back to top'}, [
        span(classes: 'logo-mark', []),
      ]),
      nav(classes: 'nav-bar__links', attributes: {'aria-label': 'Sections'}, [
        for (final section in PortfolioSection.values)
          a(href: section.href, classes: 'nav-link', attributes: {'data-nav-link': section.id}, [.text(section.label)]),
      ]),
      div(classes: 'nav-bar__actions', [
        button(
          classes: 'icon-button theme-toggle',
          attributes: {'type': 'button', 'data-theme-toggle': '', 'aria-label': 'Toggle light and dark theme'},
          [
            img(src: '/images/light_mode.svg', alt: '', width: 28, height: 28, classes: 'theme-toggle__to-light'),
            img(src: '/images/dark_mode.svg', alt: '', width: 28, height: 28, classes: 'theme-toggle__to-dark'),
          ],
        ),
        button(
          classes: 'icon-button nav-bar__menu-button',
          attributes: {
            'type': 'button',
            'data-menu-open': '',
            'aria-label': 'Open menu',
            'aria-controls': 'mobile-menu',
            'aria-expanded': 'false',
          },
          [AppIcon(AppIconData.menu, size: 28)],
        ),
      ]),
    ]);
  }
}
