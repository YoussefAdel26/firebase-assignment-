class Course {
  final String id;
  final String name; 
  final String description;

  Course({
    required this.id,
    required this.name,
    required this.description,
  });

  factory Course.fromMap(String id, Map<String, dynamic> data) {
    return Course(
      id: id,
      name: data['name'] ?? 'No Name',
      description: data['description'] ?? 'No Description',
    );
  }
}