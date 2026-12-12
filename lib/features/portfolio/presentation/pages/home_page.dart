import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../../../shared/components/site_footer.dart';
import '../../domain/entities/portfolio.dart';
import '../components/mobile_menu.dart';
import '../components/nav_bar.dart';
import '../sections/about_section.dart';
import '../sections/contact_section.dart';
import '../sections/hero_section.dart';
import '../sections/projects_section.dart';
import '../sections/skills_section.dart';

class HomePage extends StatelessComponent {
  const HomePage({required this.portfolio, super.key});

  final Portfolio portfolio;

  @override
  Component build(BuildContext context) {
    final personal = portfolio.personal;

    return div(classes: 'page page--home', [
      const NavBar(),
      const MobileMenu(),
      main_([
        HeroSection(personal: personal),
        AboutSection(about: personal.about),
        SkillsSection(technologies: portfolio.technologies),
        ProjectsSection(projects: portfolio.projects),
        ContactSection(personal: personal),
      ]),
      const SiteFooter(),
    ]);
  }
}
