import 'package:equatable/equatable.dart';
import '../models/book.dart';

abstract class BookState extends Equatable {
  const BookState();

  @override
  List<Object?> get props => [];
}

class BookInitial extends BookState {
  const BookInitial();
}

class BookLoading extends BookState {
  const BookLoading();
}

class BookListView extends BookState {
  final List<Book> books;
  final String sortType; // 'author' or 'title'

  const BookListView({
    required this.books,
    required this.sortType,
  });

  @override
  List<Object?> get props => [books, sortType];
}

class BookDetailView extends BookState {
  final Book book;

  const BookDetailView({required this.book});

  @override
  List<Object?> get props => [book];
}

