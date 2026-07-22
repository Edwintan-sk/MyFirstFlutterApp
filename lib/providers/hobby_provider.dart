import "package:hobby_tracker/models/hobby.dart";
import 'dart:collection';
import 'package:flutter/foundation.dart';

class HobbyProvider extends ChangeNotifier {
  final List<Hobby> _hobbies = [];

 //getter
  UnmodifiableListView<Hobby> get hobbies => UnmodifiableListView(_hobbies);


//add hobby into list
  void addHobby(String name ,{ String description = ''}) {
  // Validate the hobby name
   final trimmedName = name.trim();
   
  if (trimmedName.isEmpty) {
      throw ArgumentError('Hobby name cannot be empty');
    }


    final hobby = Hobby(
      id: DateTime.now().toIso8601String(), 
      name: trimmedName, 
      description: description);
    
    _hobbies.add(hobby);

    notifyListeners();
  }
  

  //toggle the completion status of a hobby
  void toggleHobbyCompletion(String id) {
   final index = _hobbies.indexWhere(
      (hobby) => hobby.id == id,
    );
    
    if(index == -1) {
      throw ArgumentError('Hobby with the given ID not found');
    }

    final hobby = _hobbies[index];
    
    _hobbies[index] = hobby.copyWith(
      isCompleted: !hobby.isCompleted
    );

    notifyListeners();
  }

  void removeHobby(String id) {
    
    final index = _hobbies.indexWhere(
      (hobby) => hobby.id == id,
    );
    
    if(index == -1) {
      throw ArgumentError('Hobby with the given ID not found');
    }

    _hobbies.removeAt(index);
    notifyListeners();
  }
}