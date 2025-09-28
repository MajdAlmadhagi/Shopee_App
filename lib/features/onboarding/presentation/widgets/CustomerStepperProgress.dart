import 'package:flutter/material.dart';

class CustomStepper extends StatelessWidget {
  final int currentStep; // يبدأ من 0
  final int totalSteps;

  const CustomStepper({
    Key? key,
    required this.currentStep,
    this.totalSteps = 3,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 32,
      child: Row(
        children: List.generate(totalSteps, (index) {
          final isActive = index <= currentStep;
          return Expanded(
            child: Row(
              children: [
                // الدائرة
                Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    color: isActive ? Colors.blue : Colors.green,
                    border: Border.all(
                      color: isActive ? Colors.white70 : Colors.blue[100]!,
                      width: 3,
                    ),
                    shape: BoxShape.circle,
                  ),
                ),
                // الخط إلا بعد آخر دائرة
                if (index != totalSteps - 1)
                  Expanded(
                    child: Container(
                      height: 9,
                      color: isActive ? Colors.blue : Colors.blue[100],
                    ),
                  ),
              ],
            ),
          );
        }),
      ),
    );
  }
}