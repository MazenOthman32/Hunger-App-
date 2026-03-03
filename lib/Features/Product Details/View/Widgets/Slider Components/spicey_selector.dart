import 'package:flutter/material.dart';

class SpicySelector extends StatefulWidget {
  const SpicySelector({super.key});

  @override
  State<SpicySelector> createState() => _SpicySelectorState();
}

class _SpicySelectorState extends State<SpicySelector> {
  int selectedLevel = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Spicy Level",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(5, (index) {
            int level = index + 1;
            bool isSelected = selectedLevel == level;

            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedLevel = level;
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isSelected
                      ? Colors.red.shade100
                      : Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isSelected ? Colors.red : Colors.transparent,
                    width: 2,
                  ),
                  boxShadow: [
                    if (isSelected)
                      BoxShadow(
                        color: Colors.red.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      children: List.generate(
                        level,
                        (i) =>
                            const Text("🌶️", style: TextStyle(fontSize: 18)),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "Level $level",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: isSelected ? Colors.red : Colors.grey.shade700,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}
