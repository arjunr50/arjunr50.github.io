import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

import 'features/portfolio/domain/entities/portfolio.dart';
import 'features/portfolio/presentation/pages/home_page.dart';
import 'features/privacy_policy/presentation/pages/tudu_privacy_policy_page.dart';

class App extends StatelessComponent {
  const App({required this.portfolio, super.key});

  final Portfolio portfolio;

  @override
  Component build(BuildContext context) {
    final name = portfolio.personal.name;

    return Router(
      routes: [
        Route(
          path: '/',
          title: '$name | Portfolio',
          builder: (context, state) => HomePage(portfolio: portfolio),
        ),
        Route(
          path: '/tudu-privacy-policy',
          title: 'Privacy Policy | TUDU',
          builder: (context, state) => const TuduPrivacyPolicyPage(),
        ),
      ],
    );
  }
}
