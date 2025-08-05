import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomStepper extends StatelessWidget {
  final bool isFast;
  final bool isLast;
  final bool isCompleted;
  final Color? activeColor;
  final Color? inactiveColor;
  final double? lineHeight;
  final double? lineThickness;
  final double? nodeSize;
  const CustomStepper({
    super.key,
    this.isFast = true,
    this.isLast = true,
    this.isCompleted = false,
    this.activeColor,
    this.inactiveColor,
    this.lineHeight,
    this.lineThickness,
    this.nodeSize,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        //first line
        isFast
            ? _stepperLine(
                context,
                isCompleted ? activeColor : inactiveColor,
                lineHeight,
                lineThickness,
              )
            : SizedBox.shrink(),

        // circular node
        Container(
          height: nodeSize ?? 30.r,
          width: nodeSize ?? 30.r,
          padding: EdgeInsets.all(2.h),
          decoration: BoxDecoration(
            color: isCompleted
                ? activeColor ?? Theme.of(context).primaryColor
                : inactiveColor ?? Colors.blueGrey.shade100,
            borderRadius: BorderRadius.circular(100.h),
          ),
          child: isCompleted
              ? Icon(Icons.done, color: Colors.white)
              : _showDot(
                  context,
                  isCompleted
                      ? activeColor ?? Theme.of(context).primaryColor
                      : inactiveColor ?? Colors.blueGrey.shade100,
                ),
        ),

        //last line
        isLast
            ? _stepperLine(
                context,
                isCompleted ? activeColor : inactiveColor,
                lineHeight,
                lineThickness,
              )
            : SizedBox.shrink(),
      ],
    );
  }
}

// stepper line
Widget _stepperLine(
  BuildContext context,
  Color? lineColor,
  double? lineHeight,
  double? lineThickness,
) {
  return Container(
    color: lineColor ?? Colors.blueGrey.shade100,
    height: lineHeight ?? 30.h,
    width: lineThickness ?? 3.w,
  );
}

// dot widget
Widget _showDot(BuildContext context, Color? dotColor) {
  return Container(
    decoration: BoxDecoration(
      color: dotColor ?? Colors.blueGrey.shade100,
      borderRadius: BorderRadius.circular(100.h),
      border: Border.all(color: Colors.white, width: 3.w),
    ),
  );
}
