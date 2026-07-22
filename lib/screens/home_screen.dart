import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/hobby_provider.dart';
import '../widgets/hobby_list_item.dart';
import 'add_hobby_screen.dart';


class HomeScreen extends StatelessWidget {
  
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final hobbyProvider = context.watch<HobbyProvider>();
    final hobbies = hobbyProvider.hobbies;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 127, 154, 176),
        foregroundColor: Colors.grey[800],
        title: Text('Hobby Tracker', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
      ),
      body: hobbies.isEmpty 
      ? const Center(
          child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.interests_outlined,
                    size: 64,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 16),
                  Text('No hobbies added yet!'),
                  SizedBox(height: 8),
                  Text('Tap the + button to add your first hobby.'),
                ],
              ),
      )
       : ListView.builder(
        itemCount: hobbies.length,
        itemBuilder: (context, index) {
          final hobby = hobbies[index];

          return HobbyListItem(
            key: ValueKey(hobby.id),
            hobby: hobby,
            onToggle: (_){
              context.
                read<HobbyProvider>().
                toggleHobbyCompletion(hobby.id);
            },
            onDelete: () {
              context.
                read<HobbyProvider>().
                removeHobby(hobby.id);
            }
          );
        }
      )

      ,floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddHobbyScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}