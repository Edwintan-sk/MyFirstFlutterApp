class Hobby {
  final String name;
  final String description;
  final String id;
  final bool isCompleted;

  //constructor
  const Hobby({
    required this.name, 
    this.description = '', 
    required this.id,
    this.isCompleted = false});

  //replace the current instance with a new instance with updated values
  Hobby copyWith({
    String? name,
    String? description,
    String? id,
    bool? isCompleted,
  }) {
    return Hobby(
      name: name ?? this.name,
      description: description ?? this.description,
      id: id ?? this.id,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}