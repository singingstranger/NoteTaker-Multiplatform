import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../viewmodels/note_vm.dart';

class NotePage extends StatelessWidget {
  final controller = TextEditingController();

  NotePage({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<NotesViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Notes'),
        backgroundColor: Colors.lightBlue[300],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            // --- Input Row ---
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: InputDecoration(
                      hintText: 'Enter a note',
                      filled: true,
                      fillColor: Colors.grey[200],
                      contentPadding:
                          EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {
                    if (controller.text.isNotEmpty) {
                      vm.addNote(controller.text);
                      controller.clear();
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.lightBlue[300],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text('Add'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // --- Notes List ---
            Expanded(
              child: Consumer<NotesViewModel>(
                builder: (context, vm, child) {
                  if (vm.notes.isEmpty) {
                    return Center(
                      child: Text(
                        'No notes yet',
                        style: TextStyle(color: Colors.grey[500]),
                      ),
                    );
                  }

                  return ListView.builder(
                    itemCount: vm.notes.length,
                    itemBuilder: (context, index) {
                      final note = vm.notes[index];

                      return Container(
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.lightBlue[100],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ListTile(
                          title: Text(
                            note.text,
                            style: TextStyle(fontSize: 16),
                          ),
                          subtitle: Text(
                            DateFormat('yyyy-MM-dd – kk:mm').format(
                                DateTime.fromMillisecondsSinceEpoch(
                                    note.createdDateTime)),
                            style: TextStyle(fontSize: 12),
                          ),
                          onTap: () async {
                            final controller =
                                TextEditingController(text: note.text);

                            final updatedText = await showDialog<String>(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: Text('Edit Note'),
                                content: TextField(controller: controller),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(context, null),
                                    child: Text('Cancel'),
                                  ),
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(context, controller.text),
                                    child: Text('Save'),
                                  ),
                                ],
                              ),
                            );

                            if (updatedText != null && updatedText.isNotEmpty) {
                              note.text = updatedText;
                              vm.editNote(note);
                            }
                          },
                          trailing: IconButton(
                            icon: Icon(Icons.delete),
                            onPressed: () => vm.deleteNote(note.id!),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}