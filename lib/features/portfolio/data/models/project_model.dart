import '../../../../core/utils/json_reader.dart';
import '../../domain/entities/project.dart';

class ProjectModel extends Project {
  const ProjectModel({
    required super.title,
    required super.description,
    required super.imageUrls,
    required super.url,
    required super.techStack,
    required super.category,
  });

  factory ProjectModel.fromJson(JsonReader json) => ProjectModel(
    title: json.string('title'),
    description: json.string('description'),
    imageUrls: json.stringList('image'),
    url: json.string('url'),
    techStack: json.stringList('tech_stack'),
    category: json.string('category'),
  );
}
