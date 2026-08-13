import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state.dart';
import '../theme.dart';
import '../models.dart';

class CheckInFlowSheet extends StatefulWidget {
  final Cafe cafe;

  const CheckInFlowSheet({super.key, required this.cafe});

  @override
  State<CheckInFlowSheet> createState() => _CheckInFlowSheetState();
}

class _CheckInFlowSheetState extends State<CheckInFlowSheet> {
  double rating = 5.0;
  final List<String> availableTags = [
    "Coffee", "Food", "Ambience", "Music", "Outdoor seating", "Aesthetic", "Great for work", "Great for friends"
  ];
  final Set<String> selectedTags = {"Coffee", "Ambience", "Aesthetic"};
  final TextEditingController noteController = TextEditingController();
  bool isUploadingPhoto = false;
  String? mockPhotoPath;

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppState>(context, listen: false);

    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Handle bar
            Center(
              child: Container(
                width: 40,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Header
            Text(
              "Check in at ${widget.cafe.name}",
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: CafeQuestTheme.darkPlum,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              "Share your experience and complete your quest progress",
              style: TextStyle(
                fontSize: 13,
                color: CafeQuestTheme.rose.withOpacity(0.7),
              ),
            ),
            const SizedBox(height: 20),

            // Stars Rating Selector
            const Text(
              "How was your visit?",
              style: TextStyle(fontWeight: FontWeight.bold, color: CafeQuestTheme.darkPlum),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                final starVal = index + 1.0;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      rating = starVal;
                    });
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: Icon(
                      Icons.star_rounded,
                      size: 40,
                      color: starVal <= rating ? Colors.amber : Colors.grey.withOpacity(0.3),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 20),

            // Selective Tags
            const Text(
              "What did you like?",
              style: TextStyle(fontWeight: FontWeight.bold, color: CafeQuestTheme.darkPlum),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: availableTags.map((tag) {
                final isSelected = selectedTags.contains(tag);
                return FilterChip(
                  label: Text(
                    tag,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: isSelected ? Colors.white : CafeQuestTheme.darkPlum,
                    ),
                  ),
                  selected: isSelected,
                  selectedColor: CafeQuestTheme.darkPlum,
                  backgroundColor: CafeQuestTheme.cream.withOpacity(0.1),
                  surfaceTintColor: Colors.transparent,
                  checkmarkColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    side: BorderSide(
                      color: isSelected ? Colors.transparent : CafeQuestTheme.peach.withOpacity(0.3),
                    ),
                  ),
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        selectedTags.add(tag);
                      } else {
                        selectedTags.remove(tag);
                      }
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 20),

            // Short Note
            const Text(
              "Add a short note (optional)",
              style: TextStyle(fontWeight: FontWeight.bold, color: CafeQuestTheme.darkPlum),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: noteController,
              decoration: InputDecoration(
                hintText: "What did you order? How was the service?",
                hintStyle: TextStyle(color: CafeQuestTheme.rose.withOpacity(0.4), fontSize: 13),
                filled: true,
                fillColor: CafeQuestTheme.cream.withOpacity(0.1),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: CafeQuestTheme.peach.withOpacity(0.3)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: CafeQuestTheme.peach.withOpacity(0.3)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: CafeQuestTheme.darkPlum),
                ),
              ),
              maxLines: 2,
            ),
            const SizedBox(height: 20),

            // Mock Photo Upload simulator
            InkWell(
              onTap: () {
                setState(() {
                  isUploadingPhoto = true;
                });
                Future.delayed(const Duration(milliseconds: 800), () {
                  if (mounted) {
                    setState(() {
                      isUploadingPhoto = false;
                      mockPhotoPath = "mock_uploaded_image.jpg";
                    });
                  }
                });
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: CafeQuestTheme.cream.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: CafeQuestTheme.peach.withOpacity(0.3), style: BorderStyle.solid),
                ),
                child: Center(
                  child: isUploadingPhoto
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2, color: CafeQuestTheme.rose),
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              mockPhotoPath != null ? Icons.check_circle_rounded : Icons.camera_alt_rounded,
                              color: mockPhotoPath != null ? Colors.green : CafeQuestTheme.rose,
                              size: 18,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              mockPhotoPath != null ? "Photo attached successfully!" : "Add a photo",
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: mockPhotoPath != null ? Colors.green : CafeQuestTheme.rose,
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Submit Button
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context); // Close the bottom sheet first

                // Perform check in
                state.checkInCafe(
                  widget.cafe.id,
                  rating,
                  selectedTags.toList(),
                  noteController.text,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: CafeQuestTheme.darkPlum,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text("Complete Check-in", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}
