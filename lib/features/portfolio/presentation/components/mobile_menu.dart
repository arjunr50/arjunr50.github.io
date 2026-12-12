import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../../../shared/components/app_icon.dart';
import '../portfolio_section.dart';

class MobileMenu extends StatelessComponent {
  const MobileMenu({super.key});

  @override
  Component build(BuildContext context) {
    return div(
      id: 'mobile-menu',
      classes: 'mobile-menu',
      attributes: {'role': 'dialog', 'aria-modal': 'true', 'aria-label': 'Sections', 'hidden': ''},
      [
        button(
          classes: 'icon-button mobile-menu__close',
          attributes: {'type': 'button', 'data-menu-close': '', 'aria-label': 'Close menu'},
          [AppIcon(AppIconData.close, size: 28)],
        ),
        nav([
          for (final section in PortfolioSection.values)
            a(
              href: section.href,
              classes: 'mobile-menu__link',
              attributes: {'data-nav-link': section.id, 'data-menu-close': ''},
              [.text(section.label)],
            ),
        ]),
      ],
    );
  }
}
