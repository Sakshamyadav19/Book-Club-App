import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/book.dart';
import 'book_state.dart';

class BookCubit extends Cubit<BookState> {
  List<Book> _allBooks = [];

  BookCubit() : super(const BookInitial()) {
    _initializeBooks();
  }

  void _initializeBooks() {
    _allBooks = [
      const Book(
        id: '1',
        title: 'DON\'T LOOK BACK',
        author: 'ISAAC NELSON',
        description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Quisque non magna sed nulla facilisis malesuada. Integer vitae elit id elit egestas lacinia.',
        imageUrl: 'assets/1.png',
        year: 2020,
      ),
      const Book(
        id: '2',
        title: 'the big deal',
        author: 'HISHAM AL GURG',
        description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Fusce sed sapien nec turpis tincidunt dapibus. Proin in semper nisi.',
        imageUrl: 'assets/2.png',
        year: 2021,
      ),
      const Book(
        id: '3',
        title: 'A Clockwork Orange',
        author: 'Anthony Burgess',
        description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nulla facilisi. Sed sagittis urna vel ligula malesuada, sit amet ullamcorper massa lacinia.',
        imageUrl: 'assets/3.png',
        year: 1962,
      ),
      const Book(
        id: '4',
        title: 'little gods',
        author: 'MENG JIN',
        description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Vestibulum eu arcu ut odio luctus ultricies. Integer eget dictum lorem.',
        imageUrl: 'assets/4.png',
        year: 2020,
      ),
      const Book(
        id: '5',
        title: 'James and the Giant Peach',
        author: 'Roald Dahl',
        description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nam mollis velit sed dui faucibus, nec feugiat orci lacinia.',
        imageUrl: 'assets/5.png',
        year: 1961,
      ),
      const Book(
        id: '6',
        title: 'The Imperfections of Memory',
        author: 'Angelina Aludo',
        description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Aenean vehicula ligula vel quam iaculis, vel porta ex imperdiet.',
        imageUrl: 'assets/6.png',
        year: 2019,
      ),
      const Book(
        id: '7',
        title: 'Carmer and Grit',
        author: 'Sarah Jean Horwitz',
        description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur euismod augue in ipsum volutpat, vel volutpat augue commodo.',
        imageUrl: 'assets/7.png',
        year: 2017,
      ),
    ];

    // Initialize with books sorted by author
    sortByAuthor();
  }

  void sortByAuthor() async {
    emit(const BookLoading());
    
    // Simulate loading delay for shimmer effect
    await Future.delayed(const Duration(milliseconds: 400));
    
    final sortedBooks = List<Book>.from(_allBooks);
    sortedBooks.sort((a, b) => a.author.compareTo(b.author));
    
    emit(BookListView(books: sortedBooks, sortType: 'author'));
  }

  void sortByTitle() async {
    emit(const BookLoading());
    
    // Simulate loading delay for shimmer effect
    await Future.delayed(const Duration(milliseconds: 400));
    
    final sortedBooks = List<Book>.from(_allBooks);
    sortedBooks.sort((a, b) => a.title.compareTo(b.title));
    
    emit(BookListView(books: sortedBooks, sortType: 'title'));
  }

  void showBookDetail(Book book) {
    emit(BookDetailView(book: book));
  }

  void showBookList() {
    // Get current sort type from the last BookListView state
    String sortType = 'author';
    if (state is BookListView) {
      sortType = (state as BookListView).sortType;
    }
    
    // Re-emit the list view with current sort
    if (sortType == 'author') {
      sortByAuthor();
    } else {
      sortByTitle();
    }
  }
}

