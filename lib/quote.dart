class Quote {

  final String text;
  final String author;

  // new features for lab part 1
  final String category;
  int likes;

  // new feature for lab part 2
  final DateTime createdAt;

  //  normal constructor, as we've already seen

  //  Quote(String author, String text){
  //    this.text = text;
  //    this.author = author;
  //  }

  //  constructor with named parameters

  //  Quote({ String author, String text }){
  //    this.text = text;
  //    this.author = author;
  //  }

  // constructor with named parameters
  // & automatically assigns named arguments to class properties

  Quote({ required this.text,
  required this.author,
  this.category = 'General',
  this.likes = 0,
  DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

}