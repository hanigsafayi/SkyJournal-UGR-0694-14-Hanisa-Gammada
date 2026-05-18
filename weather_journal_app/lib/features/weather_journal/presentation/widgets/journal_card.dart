import 'package:flutter/material.dart';
import '../../data/models/journal_model.dart';

class JournalCard extends StatelessWidget {
  final JournalModel journal;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  const JournalCard({
    super.key,
    required this.journal,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: const Color(0xff161a1d), // Deep dark grey card background
        borderRadius: BorderRadius.circular(24.0), // Smooth rounded corners
        border: Border.all(
          color: Colors.white.withOpacity(0.05), // Subtle border
          width: 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left side: Text Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // City Title
                Text(
                  journal.city,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 12),
                
                // Mood Row
                Row(
                  children: [
                    Text(
                      "MOOD  ",
                      style: TextStyle(
                        color: Colors.blueAccent.shade100.withOpacity(0.8),
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    ),
                    Text(
                      journal.mood,
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                
                // Temperature Row
                Row(
                  children: [
                    Text(
                      "TEMP  ",
                      style: TextStyle(
                        color: Colors.blueAccent.shade100.withOpacity(0.8),
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    ),
                    Text(
                      "${journal.temperature} °C",
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                
                // Journal Note / Preview
                Text(
                  '"${journal.note}"',
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                    fontStyle: FontStyle.italic,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          
          // Right side: Edit & Delete Icons
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: onEdit,
                    icon: Icon(
                      Icons.edit_outlined, 
                      size: 20, 
                      color: Colors.blueAccent.shade100, // Corrected color placement
                    ),
                    constraints: const BoxConstraints(),
                    padding: const EdgeInsets.all(8),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    onPressed: onDelete,
                    icon: Icon(
                      Icons.delete_outline, 
                      size: 20, 
                      color: Colors.grey.shade600, // Corrected color placement
                    ),
                    constraints: const BoxConstraints(),
                    padding: const EdgeInsets.all(8),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}