class Personal {
  const Personal({
    required this.name,
    required this.titles,
    required this.about,
    required this.description,
    required this.projectCount,
    required this.yearsOfExperience,
    required this.phone,
    required this.email,
    required this.location,
    required this.contactMessage,
    required this.linkedinUrl,
    required this.githubUrl,
  });

  final String name;
  final List<String> titles;
  final String about;
  final String description;
  final int projectCount;
  final double yearsOfExperience;
  final String phone;
  final String email;
  final List<String> location;
  final String contactMessage;
  final String linkedinUrl;
  final String githubUrl;
}
