import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/book_model.dart';
import '../providers/book_search_provider.dart';

class BookSearchScreen extends StatefulWidget {
  const BookSearchScreen({super.key});

  @override
  State<BookSearchScreen> createState() => _BookSearchScreenState();
}

class _BookSearchScreenState extends State<BookSearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearch() {
    final query = _searchController.text.trim();
    if (query.isNotEmpty) {
      context.read<BookSearchProvider>().searchBooks(query);
    }
  }

  void _onClear() {
    _searchController.clear();
    context.read<BookSearchProvider>().clearSearch();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Busca de Livros'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: const InputDecoration(
                      labelText: 'Buscar por título ou autor',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (value) => _onSearch(),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: _onClear,
                  tooltip: 'Limpar busca',
                ),
                IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: _onSearch,
                  tooltip: 'Buscar',
                ),
              ],
            ),
            const SizedBox(height: 20),

            Expanded(
              child: Consumer<BookSearchProvider>(
                builder: (context, provider, child) {
                  switch (provider.state) {
                    case SearchState.loading:
                      return const Center(child: CircularProgressIndicator());
                    
                    case SearchState.error:
                      return Center(child: Text(provider.errorMessage, style: const TextStyle(color: Colors.red)));
                    
                    case SearchState.success:
                      return ListView.builder(
                        itemCount: provider.books.length,
                        itemBuilder: (context, index) {
                          final book = provider.books[index];
                          return BookListItem(book: book);
                        },
                      );
                    
                    case SearchState.initial:
                    default:
                      return const Center(child: Text('Digite um termo para iniciar a busca.'));
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class BookListItem extends StatelessWidget {
  final Book book;

  const BookListItem({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    final coverUrl = book.coverUrl;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: ListTile(
        leading: (coverUrl != null)
            ? Image.network(
                coverUrl,
                width: 50,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.broken_image, size: 50);
                },
              )
            : const Icon(Icons.book, size: 50),
        title: Text(book.title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(book.authors.join(', ')),
        isThreeLine: true,
      ),
    );
  }
}