import 'package:flutter/material.dart';
import '../models/hobby.dart';


class HobbyListItem extends StatelessWidget {
  final Hobby hobby;
  final ValueChanged<bool?> onToggle;
  final VoidCallback onDelete;
  
  
  const HobbyListItem({
    required this.hobby,
    required this.onToggle,
    required this.onDelete,
    super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: () => onToggle(!hobby.isCompleted),
        
        leading: Checkbox(
          value: hobby.isCompleted,
          onChanged: onToggle,
        ),
        title: Text(
          hobby.name,
          style: TextStyle(
            decoration: hobby.isCompleted ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: Text(
          hobby.description,
          style: TextStyle(
            decoration: hobby.isCompleted ? TextDecoration.lineThrough : null,
          ),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete),
          onPressed: onDelete,
        ),
      ),
    );
  }
}