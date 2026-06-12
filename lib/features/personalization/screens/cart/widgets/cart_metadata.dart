import 'package:flutter/material.dart';

class BCartMetadata extends StatelessWidget {
  const BCartMetadata({super.key, required this.selectedVariation});

  final Map<String, String>? selectedVariation;

  @override
  Widget build(BuildContext context) {
    if (selectedVariation == null || selectedVariation!.isEmpty) {
      return const SizedBox.shrink();
    }

    final List<InlineSpan> spans = [];

    selectedVariation!.forEach((key, value) {
      spans.add(
        TextSpan(text: '$key ', style: Theme.of(context).textTheme.bodySmall),
      );
      spans.add(
        TextSpan(text: '$value ', style: Theme.of(context).textTheme.bodyLarge),
      );
    });

    return RichText(
      overflow: TextOverflow.ellipsis,
      text: TextSpan(children: spans),
    );
  }
}
