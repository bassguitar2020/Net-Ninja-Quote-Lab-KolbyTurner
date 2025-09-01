import 'package:flutter/material.dart';
import 'quote.dart';

class QuoteCard extends StatelessWidget {

  final Quote quote;

  // callback function when the like button is pressed
  final VoidCallback onLike;

  // updated constructor
  QuoteCard({
    super.key,
    required this.quote,
    required this.onLike,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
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
              SizedBox(height: 6.0),
              Text(
                quote.author,
                style: TextStyle(
                  fontSize: 14.0,
                  color: Colors.grey[800],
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
              ],
            ),
            ],
          ),
        )
    );
  }
}