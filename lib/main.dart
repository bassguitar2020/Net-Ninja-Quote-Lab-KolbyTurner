import 'package:flutter/material.dart';
import 'quote.dart';
import 'quote_card.dart';

void main() => runApp(MaterialApp(
  home: QuoteList()
));

class QuoteList extends StatefulWidget {
  @override
  _QuoteListState createState() => _QuoteListState();
}

class _QuoteListState extends State<QuoteList> {

  // updated list to include categories
  List<Quote> quotes = [
    Quote(author: 'Oscar Wilde', text: 'Be yourself; everyone else is already taken', category: 'Inspiration'),
    Quote(author: 'Oscar Wilde', text: 'I have nothing to declare except my genius', category: 'Humor'),
    Quote(author: 'Oscar Wilde', text: 'The truth is rarely pure and never simple', category: 'Philosophy')
  ];

  // function to like a quote
  void likeQuote(Quote quote) {
    setState(() => quote.likes++);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text('Awesome Quotes'),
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
          );
        },
      ),
    );
  }
}





