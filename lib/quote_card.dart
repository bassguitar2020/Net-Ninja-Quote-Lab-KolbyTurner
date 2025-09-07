import 'package:flutter/material.dart';
import 'quote.dart';
import 'package:intl/intl.dart';

class QuoteCard extends StatelessWidget {

  final Quote quote;

  // callback function when the like button is pressed
  final VoidCallback onLike;

  // callback function when the delete button is pressed
  final VoidCallback onDelete;

  // updated constructor
  const QuoteCard({
    super.key,
    required this.quote,
    required this.onLike,
    required this.onDelete,
  });

  Color _cardColor(BuildContext context, String category) {
    final lc = category.toLowerCase();
    if (lc.contains("inspiration")) {
      return Colors.blueAccent.shade100.withAlpha(100);
    } else if (lc.contains("humor")) {
      return Colors.amber.shade100;
    } else if (lc.contains("philosophy")) {
      return Colors.greenAccent.shade100.withAlpha(75);
    } else {
      return Theme.of(context).colorScheme.surface;
    }
  }

  @override
  Widget build(BuildContext context) {

    final dateString = DateFormat('MMM d, yyyy').format(quote.createdAt);

    return Card(
        color: _cardColor(context, quote.category),
        margin: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 0),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Text(
                quote.text,
                style: TextStyle(
                  fontSize: 18.0,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 6.0),
              Text(
                quote.author,
                style: TextStyle(
                  fontSize: 14.0,
                  color: Colors.grey[800],
                ),
              ),
              Text(
                "Created: $dateString",
                style: TextStyle(
                  fontSize: 12.0,
                  color: Colors.grey[700],
                ),
              ),
              Row(
              children: [
                // Category chip
                Chip(
                  label: Text(quote.category),
                  side: BorderSide(color: Colors.grey.shade300),
                  visualDensity: VisualDensity.compact,
                ),
                const Spacer(),

                // Likes button + count
                IconButton(
                  tooltip: 'Like',
                  icon: const Icon(Icons.thumb_up),
                  onPressed: onLike,
                ),
                Text('${quote.likes}'),
                const SizedBox(width: 8),

                IconButton(
                  tooltip: 'Delete',
                  icon: const Icon(Icons.delete),
                  onPressed: onDelete,
                )
              ],
            ),
            ],
          ),
        )
    );
  }
}