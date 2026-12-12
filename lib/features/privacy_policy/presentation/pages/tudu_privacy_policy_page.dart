import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class TuduPrivacyPolicyPage extends StatelessComponent {
  const TuduPrivacyPolicyPage({super.key});

  static const developerName = 'Arjun R';
  static const contactEmail = 'arjunrkofficial@gmail.com';

  @override
  Component build(BuildContext context) {
    return main_(classes: 'page page--policy', [
      article(classes: 'policy', [
        h1([.text('Privacy Policy for TUDU')]),
        p(classes: 'policy__meta', [.text('Effective date: 18 December 2025 · Last updated: 12 December 2026')]),
        p([
          .text(
            'TUDU is a simple to-do app developed by $developerName. This policy explains what happens to the '
            'information you enter in the app. In short: everything stays on your device, and the developer never '
            'collects or sees it.',
          ),
        ]),
        ..._section('Information We Collect', [
          'TUDU does not collect any personal information. The app does not require an account, and the developer '
              'does not receive, store, or have access to any data you enter.',
        ]),
        ..._section('Data Stored on Your Device', [
          'The tasks you create are saved only in the app’s local storage on your device, so that they are still '
              'there the next time you open the app. This data is not sent to any server, cloud service, or third '
              'party.',
          'If your device’s own backup feature is turned on (for example, Android backup to your Google account or '
              'iCloud backup on iOS), your operating system may include TUDU’s data in your personal backups. These '
              'backups are managed by your device and your account settings, not by TUDU, and the developer cannot '
              'access them.',
        ]),
        ..._section('Third-Party Services', [
          'TUDU does not use analytics, advertising, crash reporting, or any other third-party services that collect '
              'data about you.',
        ]),
        ..._section('Deleting Your Data', [
          'You can delete individual tasks within the app at any time. To remove all of TUDU’s data, clear the '
              'app’s storage in your device settings or uninstall the app.',
        ]),
        ..._section('Data Security', [
          'Because your tasks are stored only on your device, they are protected by your device’s own security, '
              'such as your screen lock.',
        ]),
        ..._section('Children’s Privacy', [
          'TUDU does not collect personal information from anyone, including children under the age of 13.',
        ]),
        ..._section('Changes to This Policy', [
          'This policy may be updated from time to time. Any changes will be published on this page, and the '
              '“Last updated” date above will change accordingly.',
        ]),
        h2([.text('Contact')]),
        p([
          .text('If you have any questions about this privacy policy, contact $developerName at '),
          a(href: 'mailto:$contactEmail', [.text(contactEmail)]),
          .text('.'),
        ]),
      ]),
    ]);
  }

  List<Component> _section(String heading, List<String> paragraphs) => [
    h2([.text(heading)]),
    for (final paragraph in paragraphs) p([.text(paragraph)]),
  ];
}
