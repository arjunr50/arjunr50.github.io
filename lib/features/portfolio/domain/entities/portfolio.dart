import 'personal.dart';
import 'project.dart';
import 'technology.dart';

class Portfolio {
  const Portfolio({required this.personal, required this.projects, required this.technologies});

  final Personal personal;
  final List<Project> projects;
  final List<Technology> technologies;
}
