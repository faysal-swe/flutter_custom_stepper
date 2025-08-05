import 'package:custom_stepper/widgets/custom_stepper_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StepperExample extends StatelessWidget {
  const StepperExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Stepper example"), centerTitle: true),
      body: Center(
        child: Column(
          children: [
            CustomStepper(
              isFast: false,
              isLast: true,
              activeColor: Colors.green,
              inactiveColor: Colors.green,
              isCompleted: true,
              nodeSize: 25.r,
            ),
            CustomStepper(
              isFast: true,
              isLast: true,
              activeColor: Colors.green,
              inactiveColor: Colors.green,
              nodeSize: 25.r,
            ),
            CustomStepper(
              isFast: true,
              isLast: false,
              activeColor: Colors.green,
              inactiveColor: Colors.green,
              nodeSize: 25.r,
            ),
          ],
        ),
      ),
    );
  }
}
