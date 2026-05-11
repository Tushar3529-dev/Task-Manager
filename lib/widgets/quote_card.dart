import 'package:flutter/material.dart';

import '../models/quote_model.dart';

class QuoteCard extends StatelessWidget {
  const QuoteCard({super.key, required this.snapshot, required this.onRefresh});

  final AsyncSnapshot<QuoteModel> snapshot;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 180),
          child: _buildContent(context, colorScheme),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, ColorScheme colorScheme) {
    if (snapshot.connectionState != ConnectionState.done) {
      return Row(
        key: const ValueKey<String>('quote-loading'),
        children: [
          const SizedBox.square(
            dimension: 22,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Loading quote...',
              style: TextStyle(color: colorScheme.onSurfaceVariant),
            ),
          ),
        ],
      );
    }

    if (snapshot.hasError || !snapshot.hasData) {
      return Row(
        key: const ValueKey<String>('quote-error'),
        children: [
          Icon(Icons.format_quote, color: colorScheme.secondary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Motivation is taking a short break.',
              style: TextStyle(color: colorScheme.onSurfaceVariant),
            ),
          ),
          IconButton(
            tooltip: 'Retry quote',
            onPressed: onRefresh,
            icon: const Icon(Icons.refresh),
          ),
        ],
      );
    }

    final quote = snapshot.data!;
    return Column(
      key: const ValueKey<String>('quote-success'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.format_quote, color: colorScheme.secondary),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                quote.content,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
            ),
            IconButton(
              tooltip: 'New quote',
              onPressed: onRefresh,
              icon: const Icon(Icons.refresh),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.only(left: 34),
          child: Text(
            quote.author,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}
