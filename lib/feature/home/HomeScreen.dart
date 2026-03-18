import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../details/DetailsScreen.dart';
import 'home_cubit/home_cubit.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  final TextEditingController _searchController = TextEditingController();
  String selectedCategory = "All";

  final List<String> categories = [
    "All", "Fiction", "History", "Science", "Biography", "Business", "Art"
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // 1. Premium Header with Search
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 32, 24, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Welcome back,",
                              style: TextStyle(
                                fontSize: 16,
                                color: colorScheme.primary.withOpacity(0.6),
                              ),
                            ),
                            Text(
                              "Reader!",
                              style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.w900,
                                color: colorScheme.primary,
                                height: 1.1,
                              ),
                            ),
                          ],
                        ),
                        CircleAvatar(
                          radius: 24,
                          backgroundColor: colorScheme.secondary.withOpacity(0.2),
                          child: Icon(Icons.person_outline, color: colorScheme.primary),
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),
                    _buildModernSearchBar(colorScheme),
                  ],
                ),
              ),
            ),

            // 2. Horizontal Categories
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: SizedBox(
                  height: 45,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      final cat = categories[index];
                      final isSelected = selectedCategory == cat;
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: ChoiceChip(
                          label: Text(cat),
                          selected: isSelected,
                          onSelected: (val) {
                            setState(() => selectedCategory = cat);
                            if (cat != "All") {
                              _searchController.text = cat;
                              context.read<HomeCubit>().getBooks(cat);
                            }
                          },
                          selectedColor: colorScheme.primary,
                          labelStyle: TextStyle(
                            color: isSelected ? Colors.white : colorScheme.primary,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          ),
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                            side: BorderSide(
                              color: isSelected ? colorScheme.primary : colorScheme.primary.withOpacity(0.1),
                            ),
                          ),
                          showCheckmark: false,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),

            // 3. Books Content
            BlocConsumer<HomeCubit, HomeState>(
              listener: (context, state) {
                if (state is ErrorState) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Error: ${state.message}")),
                  );
                }
              },
              builder: (context, state) {
                if (state is BooksLoading) {
                  return const SliverFillRemaining(
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                if (state is BooksLoaded) {
                  return SliverPadding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final book = state.books[index];
                          return _buildPremiumBookCard(context, book, colorScheme);
                        },
                        childCount: state.books.length,
                      ),
                    ),
                  );
                }

                // Initial / Idle State
                return SliverFillRemaining(
                  hasScrollBody: false,
                  child: _buildIdleState(colorScheme),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildModernSearchBar(ColorScheme colorScheme) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: TextField(
        controller: _searchController,
        onSubmitted: (query) => context.read<HomeCubit>().getBooks(query),
        decoration: InputDecoration(
          hintText: "Search title, author or genre...",
          hintStyle: TextStyle(color: colorScheme.secondary.withOpacity(0.4)),
          prefixIcon: Icon(Icons.search_rounded, color: colorScheme.primary),
          suffixIcon: IconButton(
            icon: Icon(Icons.tune_rounded, color: colorScheme.secondary),
            onPressed: () {},
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        ),
      ),
    );
  }

  Widget _buildPremiumBookCard(BuildContext context, dynamic book, ColorScheme colorScheme) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => DetailsScreen(book: book)),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: colorScheme.primary.withOpacity(0.04),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            Hero(
              tag: 'book-image-${book.title}',
              child: Container(
                width: 100,
                height: 140,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  image: DecorationImage(
                    image: NetworkImage(book.highResThumbnail ?? book.thumbnail ?? ""),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (book.categories != null)
                    Text(
                      book.categories!.split(',').first.toUpperCase(),
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: colorScheme.secondary,
                        letterSpacing: 1.2,
                      ),
                    ),
                  const SizedBox(height: 4),
                  Text(
                    book.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    book.authors?.isNotEmpty == true ? book.authors!.first : "Unknown Author",
                    style: TextStyle(
                      fontSize: 14,
                      color: colorScheme.primary.withOpacity(0.6),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _buildMiniBadge(Icons.star_rounded, book.averageRating?.toString() ?? "4.5", Colors.amber),
                      const SizedBox(width: 12),
                      _buildMiniBadge(Icons.menu_book_rounded, "${book.pageCount ?? 200}", colorScheme.primary.withOpacity(0.5)),
                    ],
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios_rounded, size: 16, color: colorScheme.primary.withOpacity(0.2)),
          ],
        ),
      ),
    );
  }

  Widget _buildMiniBadge(IconData icon, String label, Color color) {
    return Row(
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildIdleState(ColorScheme colorScheme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(40),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(color: colorScheme.primary.withOpacity(0.05), blurRadius: 40),
              ],
            ),
            child: Icon(Icons.auto_stories_rounded, size: 80, color: colorScheme.secondary.withOpacity(0.5)),
          ),
          const SizedBox(height: 32),
          Text(
            "Start your adventure",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: colorScheme.primary),
          ),
          const SizedBox(height: 8),
          Text(
            "Find your favorite books and characters.",
            style: TextStyle(color: colorScheme.primary.withOpacity(0.5)),
          ),
        ],
      ),
    );
  }
}
