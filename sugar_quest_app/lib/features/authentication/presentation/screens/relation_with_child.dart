import 'package:flutter/widgets.dart';

class RelationWithChild extends StatefulWidget {
  const RelationWithChild({super.key, required this.currentStep});
  final int currentStep;
  static const int totalSteps = 5;
  @override
  State<RelationWithChild> createState() => _RelationWithChildState();
}

class _RelationWithChildState extends State<RelationWithChild> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
