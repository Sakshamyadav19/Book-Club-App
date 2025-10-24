import 'package:equatable/equatable.dart';

class Book extends Equatable {
  final String id;
  final String title;
  final String author;
  final String description;
  final String imageUrl;
  final int year;

  const Book({
    required this.id,
    required this.title,
    required this.author,
    required this.description,
    required this.imageUrl,
    required this.year,
  });

  @override
  List<Object?> get props => [id, title, author, description, imageUrl, year];

  @override
  String toString() {
    return 'Book{id: $id, title: $title, author: $author, year: $year}';
  }
}

