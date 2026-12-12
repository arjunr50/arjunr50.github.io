import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class SiteFooter extends StatelessComponent {
  const SiteFooter({super.key});

  @override
  Component build(BuildContext context) {
    return footer(classes: 'site-footer', [
      p([
        .text('Made with '),
        img(src: '/images/heart.svg', alt: 'love', width: 18, height: 18),
        .text(' in Dart, using '),
        a(href: 'https://jaspr.site', target: Target.blank, [.text('Jaspr')]),
      ]),
    ]);
  }
}
