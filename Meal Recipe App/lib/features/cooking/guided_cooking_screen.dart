import 'package:flutter/material.dart';

import '../../models/recipe.dart';

class GuidedCookingScreen extends StatefulWidget {
  const GuidedCookingScreen({required this.recipe, super.key});

  final Recipe recipe;

  @override
  State<GuidedCookingScreen> createState() => _GuidedCookingScreenState();
}

class _GuidedCookingScreenState extends State<GuidedCookingScreen> {
  int _stepIndex = 0;

  @override
  Widget build(BuildContext context) {
    final isLastStep = _stepIndex == widget.recipe.steps.length - 1;
    return Scaffold(
      appBar: AppBar(title: const Text('Guided cooking')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.recipe.name,
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(color: Colors.black54),
              ),
              const SizedBox(height: 24),
              LinearProgressIndicator(
                value: (_stepIndex + 1) / widget.recipe.steps.length,
                minHeight: 7,
                borderRadius: BorderRadius.circular(10),
              ),
              const SizedBox(height: 12),
              Text(
                'STEP ${_stepIndex + 1} OF ${widget.recipe.steps.length}',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1,
                ),
              ),
              const Spacer(),
              Text(
                widget.recipe.steps[_stepIndex],
                style: Theme.of(context).textTheme.headlineSmall
                    ?.copyWith(height: 1.35, fontWeight: FontWeight.w700),
              ),
              const Spacer(),
              Row(
                children: [
                  if (_stepIndex > 0)
                    OutlinedButton(
                      onPressed: () => setState(() => _stepIndex--),
                      child: const Text('Previous'),
                    ),
                  const Spacer(),
                  FilledButton(
                    onPressed: () {
                      if (isLastStep) {
                        Navigator.popUntil(context, (route) => route.isFirst);
                      } else {
                        setState(() => _stepIndex++);
                      }
                    },
                    child: Text(isLastStep ? 'Finish' : 'Next step'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
