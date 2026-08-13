import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state.dart';
import '../theme.dart';
import '../models.dart';
import 'cafe_details_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  String searchQuery = "";
  String selectedCategory = "All";

  final List<String> categories = ["All", "Specialty Coffee", "Brunch", "Aesthetic", "Outdoor Seating"];

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppState>(context);

    // Filter cafes by search and category
    final filteredCafes = state.cafes.where((cafe) {
      final matchesSearch = cafe.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
          cafe.location.toLowerCase().contains(searchQuery.toLowerCase());

      bool matchesCategory = true;
      if (selectedCategory != "All") {
        matchesCategory = cafe.tags.any((t) => t.toLowerCase().contains(selectedCategory.toLowerCase()));
      }

      return matchesSearch && matchesCategory;
    }).toList();

    return Scaffold(
      body: Container(
        decoration: CafeQuestTheme.gradientBackground(),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search & Filter Header
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Explore Cafes",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: CafeQuestTheme.darkPlum,
                      ),
                    ),
                    const SizedBox(height: 14),
                    // Search bar
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: CafeQuestTheme.darkPlum.withOpacity(0.04),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: TextField(
                        onChanged: (val) {
                          setState(() {
                            searchQuery = val;
                          });
                        },
                        decoration: InputDecoration(
                          hintText: "Search cafes, locations...",
                          hintStyle: TextStyle(color: CafeQuestTheme.rose.withOpacity(0.5)),
                          prefixIcon: const Icon(Icons.search_rounded, color: CafeQuestTheme.rose),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Categories Chips Slider
              SizedBox(
                height: 55,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    final cat = categories[index];
                    final isSelected = selectedCategory == cat;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8.0, top: 4, bottom: 10),
                      child: ChoiceChip(
                        label: Text(
                          cat,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: isSelected ? Colors.white : CafeQuestTheme.darkPlum,
                            fontSize: 13,
                          ),
                        ),
                        selected: isSelected,
                        selectedColor: CafeQuestTheme.darkPlum,
                        backgroundColor: Colors.white,
                        surfaceTintColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: BorderSide(
                            color: isSelected ? Colors.transparent : CafeQuestTheme.peach.withOpacity(0.3),
                          ),
                        ),
                        onSelected: (selected) {
                          setState(() {
                            selectedCategory = selected ? cat : "All";
                          });
                        },
                      ),
                    );
                  },
                ),
              ),

              // Cafes List
              Expanded(
                child: filteredCafes.isEmpty
                    ? _buildEmptyState()
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                        itemCount: filteredCafes.length,
                        itemBuilder: (context, index) {
                          final cafe = filteredCafes[index];
                          return _buildCafeCard(context, state, cafe);
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text("🤷‍♀️", style: TextStyle(fontSize: 40)),
          const SizedBox(height: 12),
          const Text(
            "No cafes found",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: CafeQuestTheme.darkPlum,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            "Try searching for another spot or tag.",
            style: TextStyle(
              fontSize: 14,
              color: CafeQuestTheme.rose.withOpacity(0.6),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCafeCard(BuildContext context, AppState state, Cafe cafe) {
    // Find associated quest names
    final eligibleQuestNames = state.quests
        .where((q) => cafe.eligibleQuestIds.contains(q.id))
        .map((q) => q.name)
        .toList();

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: CafeQuestTheme.premiumCardDecoration(),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => CafeDetailsScreen(cafe: cafe)),
            );
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Cafe Image
              Stack(
                children: [
                  Image.network(
                    cafe.imageUrl,
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      height: 180,
                      color: CafeQuestTheme.cream.withOpacity(0.3),
                      child: const Center(
                        child: Icon(Icons.broken_image, color: CafeQuestTheme.rose),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.star_rounded, color: Colors.amber, size: 16),
                          const SizedBox(width: 4),
                          Text(
                            cafe.rating.toString(),
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                              color: CafeQuestTheme.darkPlum,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              // Card Details
              Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      cafe.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: CafeQuestTheme.darkPlum,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      cafe.location,
                      style: TextStyle(
                        fontSize: 13,
                        color: CafeQuestTheme.rose.withOpacity(0.8),
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Tags chips list
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: cafe.tags.map((tag) => Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: CafeQuestTheme.cream.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: CafeQuestTheme.cream.withOpacity(0.3)),
                        ),
                        child: Text(
                          tag,
                          style: const TextStyle(
                            fontSize: 11,
                            color: CafeQuestTheme.berry,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      )).toList(),
                    ),
                    const SizedBox(height: 14),
                    const Divider(height: 1, color: Color(0xFFF3E5DE)),
                    const SizedBox(height: 14),
                    // Counts toward quests banner
                    if (eligibleQuestNames.isNotEmpty)
                      Row(
                        children: [
                          const Text("🗺️", style: TextStyle(fontSize: 14)),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              "Counts toward: ${eligibleQuestNames.join(', ')}",
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: CafeQuestTheme.rose,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
