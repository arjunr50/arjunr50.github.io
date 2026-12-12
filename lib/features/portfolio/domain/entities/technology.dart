class Technology {
  const Technology({required this.name, required this.iconUrl, required this.category, this.iconSvg});

  final String name;
  final String iconUrl;
  final String category;
  final String? iconSvg;

  Technology copyWith({String? iconSvg}) {
    return Technology(name: name, iconUrl: iconUrl, category: category, iconSvg: iconSvg ?? this.iconSvg);
  }
}
