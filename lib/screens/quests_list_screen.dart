import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state.dart';
import '../theme.dart';
import 'quest_details_screen.dart';

class QuestsListScreen extends StatelessWidget {
  const QuestsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<AppState>(context);

    return Scaffold(
      body: Container(
        decoration: CafeQuestTheme.gradientBackground(),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 20, 20, 10),
                child: Text(
                  "All Quests",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: CafeQuestTheme.darkPlum,
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  itemCount: state.quests.length,
                  itemBuilder: (context, index) {
                    final quest = state.quests[index];
                    final progressVal = quest.visitedCafeIds.length / quest.targetCafesCount;

                    return Card(
                      margin: const EdgeInsets.only(bottom: 16),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: BorderSide(color: CafeQuestTheme.cream.withOpacity(0.25)),
                      ),
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => QuestDetailsScreen(quest: quest),
                            ),
                          );
                        },
                        borderRadius: BorderRadius.circular(20),
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: quest.isCompleted
                                          ? Colors.green.withOpacity(0.1)
                                          : CafeQuestTheme.salmon.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      quest.isCompleted ? "Completed" : "Active",
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                        color: quest.isCompleted ? Colors.green : CafeQuestTheme.rose,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    "${quest.visitedCafeIds.length} / ${quest.targetCafesCount}",
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 14),
                              Text(
                                quest.name,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: CafeQuestTheme.darkPlum,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                quest.description,
                                style: TextStyle(
                                  fontSize: 13,
                                  color: CafeQuestTheme.rose.withOpacity(0.8),
                                ),
                              ),
                              const SizedBox(height: 16),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: LinearProgressIndicator(
                                  value: progressVal,
                                  backgroundColor: CafeQuestTheme.cream.withOpacity(0.2),
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    quest.isCompleted ? Colors.green : CafeQuestTheme.salmon,
                                  ),
                                  minHeight: 6,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
