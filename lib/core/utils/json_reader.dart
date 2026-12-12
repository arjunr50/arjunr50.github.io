extension type const JsonReader(Map<String, dynamic> json) {
  String string(String key) => json[key]?.toString() ?? '';

  int integer(String key) => (json[key] as num?)?.toInt() ?? 0;

  double decimal(String key) => (json[key] as num?)?.toDouble() ?? 0;

  List<String> stringList(String key) => [
    for (final value in json[key] as List? ?? const []) value.toString(),
  ];

  JsonReader object(String key) => JsonReader(json[key] as Map<String, dynamic>? ?? const {});

  List<JsonReader> objectList(String key) => [
    for (final value in json[key] as List? ?? const []) JsonReader(value as Map<String, dynamic>),
  ];
}
