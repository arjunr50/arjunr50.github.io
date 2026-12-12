import '../../../../core/utils/json_reader.dart';
import '../../domain/entities/portfolio.dart';
import 'personal_model.dart';
import 'project_model.dart';
import 'technology_model.dart';

class PortfolioModel extends Portfolio {
  const PortfolioModel({required super.personal, required super.projects, required super.technologies});

  factory PortfolioModel.fromJson(JsonReader json) => PortfolioModel(
    personal: PersonalModel.fromJson(json.object('personal')),
    projects: json.objectList('projects').map(ProjectModel.fromJson).toList(),
    technologies: json.objectList('technology').map(TechnologyModel.fromJson).toList(),
  );
}
