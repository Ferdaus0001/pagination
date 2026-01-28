import 'package:flutter/material.dart';

class LazyLoadingScreen extends StatefulWidget {
  const LazyLoadingScreen({super.key});

  @override
  State<LazyLoadingScreen> createState() => _LazyLoadingScreenState();
}

class _LazyLoadingScreenState extends State<LazyLoadingScreen> {
  final ScrollController _scrollController = ScrollController();

  // Dummy data
  final List<String> allItems = List.generate(100, (index) => "Item ${index + 1}");

  // Visible items
  List<String> visibleItems = [];

  int page = 1;
  final int limit = 11;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();

    // প্রথম page load
    loadMore();

    // Scroll listener
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200) {
        loadMore();
      }
    });
  }

  void loadMore() {
    if (isLoading) return;
    if (visibleItems.length >= allItems.length) return;

    setState(() {
      isLoading = true;
    });

    final int startIndex = (page - 1) * limit;
    final int endIndex = startIndex + limit;

    if (startIndex < allItems.length) {
      visibleItems.addAll(
        allItems.sublist(
          startIndex,
          endIndex > allItems.length ? allItems.length : endIndex,
        ),
      );
      page++;
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Lazy Loading Pagination")),
      body: ListView.builder(
        controller: _scrollController,
        itemCount: visibleItems.length + 1,
        itemBuilder: (context, index) {
          // Bottom loader or "No more data"
          if (index == visibleItems.length) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: isLoading
                    ? const CircularProgressIndicator()
                    : const Text(
                  "No more data",
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            );
          }

          // List item
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: ListTile(title: Text(visibleItems[index])),
          );
        },
      ),
    );
  }
}
