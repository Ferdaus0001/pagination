import 'package:flutter/material.dart';


class PaginationDemo extends StatefulWidget {
  const PaginationDemo({super.key});

  @override
  State<PaginationDemo> createState() => _PaginationDemoState();
}

class _PaginationDemoState extends State<PaginationDemo> {
  final ScrollController _scrollController = ScrollController();

  // 🔹 Dummy all data (API simulate)
  final List<String> allItems =
  List.generate(100, (index) => "Item ${index + 1}");

  // 🔹 Visible items
  List<String> visibleItems = [];

  int page = 1;
  final int limit = 11;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();

    // 🔥 Load first page
    loadMore();

    // 🔥 Professional scroll listener (threshold based)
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
          endIndex > allItems.length
              ? allItems.length
              : endIndex,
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
      appBar: AppBar(
        title: const Text("Lazy Loading Pagination"),
        centerTitle: true,
      ),
      body: ListView.builder(
        controller: _scrollController,
        itemCount: visibleItems.length + 1,
        itemBuilder: (context, index) {
          // 🔹 Bottom loader / end message
          if (index == visibleItems.length) {
            return Padding(
              padding: const EdgeInsets.all(14),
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

          return Card(
            margin: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 6,
            ),
            child: ListTile(
              title: Text(visibleItems[index]),
            ),
          );
        },
      ),
    );
  }
}
