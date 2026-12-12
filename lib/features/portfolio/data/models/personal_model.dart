import '../../../../core/utils/json_reader.dart';
import '../../domain/entities/personal.dart';

class PersonalModel extends Personal {
  const PersonalModel({
    required super.name,
    required super.titles,
    required super.about,
    required super.description,
    required super.projectCount,
    required super.yearsOfExperience,
    required super.phone,
    required super.email,
    required super.location,
    required super.contactMessage,
    required super.linkedinUrl,
    required super.githubUrl,
  });

  factory PersonalModel.fromJson(JsonReader json) => PersonalModel(
    name: json.string('name'),
    titles: json.stringList('title'),
    about: json.string('about'),
    description: json.string('description'),
    projectCount: json.integer('no_of_projects'),
    yearsOfExperience: json.decimal('exp'),
    phone: json.string('phone'),
    email: json.string('email'),
    location: json.stringList('location'),
    contactMessage: json.string('contact'),
    linkedinUrl: json.string('linkedin'),
    githubUrl: json.string('github'),
  );
}
