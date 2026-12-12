import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class StatCounter extends StatelessComponent {
  const StatCounter({required this.value, required this.label, required this.caption, super.key});

  final String value;
  final String label;
  final String caption;

  @override
  Component build(BuildContext context) {
    return div(classes: 'card stat', [
      span(classes: 'stat__value', [.text(value)]),
      span(classes: 'stat__label', [
        .text(label),
        br(),
        .text(caption),
      ]),
    ]);
  }
}
