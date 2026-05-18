import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/weather_bloc.dart';

class AddEditPage extends StatefulWidget {
  final bool isEdit;
  final int? id;
  final String? city;
  final String? mood;
  final String? note;

  const AddEditPage({
    super.key,
    this.isEdit = false,
    this.id,
    this.city,
    this.mood,
    this.note,
  });

  @override
  State<AddEditPage> createState() => _AddEditPageState();
}

class _AddEditPageState extends State<AddEditPage> {
  final cityController = TextEditingController();
  final moodController = TextEditingController();
  final noteController = TextEditingController();

  @override
  void initState() {
    super.initState();

    cityController.text = widget.city ?? '';
    moodController.text = widget.mood ?? '';
    noteController.text = widget.note ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF050B18),

      appBar: AppBar(
        backgroundColor: const Color(0xFF050B18),
        elevation: 0,
        centerTitle: true,
        title: Text(
          widget.isEdit ? "Edit Entry" : "Add Entry",
          style: const TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),

        child: Container(
          padding: const EdgeInsets.all(24),

          decoration: BoxDecoration(
            color: const Color(0xFF1A1F2E),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: Colors.white10,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // CITY
              const Text(
                "City",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                ),
              ),

              const SizedBox(height: 12),

              customField(
                controller: cityController,
                hint: "e.g. Addis Ababa",
                icon: Icons.location_city,
              ),

              const SizedBox(height: 28),

              // MOOD
              const Text(
                "Mood",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                ),
              ),

              const SizedBox(height: 12),

              customField(
                controller: moodController,
                hint: "How are you feeling?",
                icon: Icons.sentiment_satisfied_alt,
              ),

              const SizedBox(height: 28),

              // NOTE
              const Text(
                "Note",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                ),
              ),

              const SizedBox(height: 12),

              customField(
                controller: noteController,
                hint: "Write your thoughts...",
                icon: Icons.edit_note,
                maxLines: 5,
              ),

              const SizedBox(height: 40),

              // SAVE BUTTON
              SizedBox(
                width: double.infinity,
                height: 65,

                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.lightBlueAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(40),
                    ),
                    elevation: 10,
                  ),

                  onPressed: () {

                    if (widget.isEdit) {

                      context.read<WeatherBloc>().add(
                            UpdateJournalEvent(
                              id: widget.id!,
                              city: cityController.text,
                              mood: moodController.text,
                              note: noteController.text,
                            ),
                          );

                    } else {

                      context.read<WeatherBloc>().add(
                            AddJournalEvent(
                              city: cityController.text,
                              mood: moodController.text,
                              note: noteController.text,
                            ),
                          );
                    }

                    Navigator.pop(context);
                  },

                  child: Text(
                    widget.isEdit ? "Update" : "Save",
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              Center(
                child: Text(
                  widget.isEdit
                      ? "Your changes will be updated"
                      : "Your entry will be synced automatically",
                  style: const TextStyle(
                    color: Colors.white54,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// CUSTOM TEXT FIELD
Widget customField({
  required TextEditingController controller,
  required String hint,
  required IconData icon,
  int maxLines = 1,
}) {
  return TextField(
    controller: controller,
    maxLines: maxLines,

    style: const TextStyle(
      color: Colors.white,
      fontSize: 18,
    ),

    decoration: InputDecoration(
      hintText: hint,

      hintStyle: const TextStyle(
        color: Colors.white38,
      ),

      prefixIcon: Icon(
        icon,
        color: Colors.lightBlueAccent,
      ),

      filled: true,
      fillColor: const Color(0xFF111827),

      contentPadding: const EdgeInsets.symmetric(
        vertical: 22,
        horizontal: 20,
      ),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(22),
        borderSide: BorderSide.none,
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(22),
        borderSide: BorderSide(
          color: Colors.white.withOpacity(0.05),
        ),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(22),
        borderSide: const BorderSide(
          color: Colors.lightBlueAccent,
          width: 2,
        ),
      ),
    ),
  );
}