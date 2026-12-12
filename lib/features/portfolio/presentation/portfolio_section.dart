enum PortfolioSection {
  home('Home'),
  about('About'),
  skills('Skills'),
  projects('Projects'),
  contact('Contact');

  const PortfolioSection(this.label);

  final String label;

  String get id => name;

  String get href => '#$name';
}
