import 'package:flutter/material.dart';
import 'quote.dart';
import 'quote_card.dart';

void main() => runApp(MaterialApp(
  home: QuoteList()
));

class QuoteList extends StatefulWidget {
  const QuoteList({super.key});

  @override
  _QuoteListState createState() => _QuoteListState();
}

class _QuoteListState extends State<QuoteList> {

  // updated list to include categories
  List<Quote> quotes = [
    Quote(
      author: 'Oscar Wilde',
      text: 'Be yourself; everyone else is already taken',
      category: 'Inspiration',
      createdAt: DateTime(2025, 1, 1),
    ),
    Quote(
      author: 'Oscar Wilde',
      text: 'I have nothing to declare except my genius',
      category: 'Humor',
    ),
    Quote(
      author: 'Oscar Wilde',
      text: 'The truth is rarely pure and never simple',
      category: 'Philosophy',
    )
  ];

  // function to like a quote
  void likeQuote(Quote quote) {
    setState(() => quote.likes++);
  }

// function to delete a quote with confirmation dialog
Future<void> deleteQuote(Quote quote) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Delete Quote'),
      content: const Text('Are you sure you want to delete this quote?'),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: const Text('Delete'),
        ),
      ],
    ),
  ) ?? false;

  if (!mounted) return;
  if (confirmed) {
    setState(() => quotes.remove(quote));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Quote deleted")),
    );
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: const Text('Awesome Quotes'),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: ListView.separated(
        itemCount: quotes.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (_, i) {
          final quote = quotes[i];
          return QuoteCard(
            quote: quote,
            onLike: () => likeQuote(quote),
            onDelete: () => deleteQuote(quote),
          );
        },
      ),
    );
  }
}





