import '../../../../core/config/icon_config.dart';
import '../../../../core/utils/json_reader.dart';
import '../../domain/entities/technology.dart';

class TechnologyModel extends Technology {
  const TechnologyModel({required super.name, required super.iconUrl, required super.category});

  factory TechnologyModel.fromJson(JsonReader json) => TechnologyModel(
    name: json.string('name'),
    iconUrl: resolveIconUrl(json.string('icon')),
    category: json.string('category'),
  );

  static String resolveIconUrl(String icon) {
    final value = icon.trim();
    final isUrlOrSitePath = value.startsWith('http://') || value.startsWith('https://') || value.startsWith('/');
    if (value.isEmpty || isUrlOrSitePath) return value;

    final [name, ...rest] = value.toLowerCase().split('/');
    final variant = rest.isEmpty ? IconConfig.defaultDeviconVariant : rest.first;
    return '${IconConfig.deviconBaseUrl}/$name/$name-$variant.svg';
  }
}
