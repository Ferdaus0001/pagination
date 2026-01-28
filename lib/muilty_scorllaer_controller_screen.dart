import 'package:flutter/material.dart';

class MultiScrollerControllerScreen extends StatefulWidget {
  const MultiScrollerControllerScreen({super.key});

  @override
  State<MultiScrollerControllerScreen> createState() => _MultiScrollerControllerScreenState();
}

class _MultiScrollerControllerScreenState extends State<MultiScrollerControllerScreen> {
  final ScrollController _topController = ScrollController();
  final ScrollController _bottomController = ScrollController();

  bool _isTopScrolling = false;
  bool _isBottomScrolling = false;

  @override
  void initState() {
    super.initState();

    // Top → Bottom sync
    _topController.addListener(() {
      if (_isBottomScrolling) return; // prevent infinite loop

      _isTopScrolling = true;
      final offset = _topController.offset;

      _bottomController.jumpTo(offset); // or .animateTo() if you want smooth animation
      _isTopScrolling = false;
    });

    // Bottom → Top sync
    _bottomController.addListener(() {
      if (_isTopScrolling) return;

      _isBottomScrolling = true;
      final offset = _bottomController.offset;

      _topController.jumpTo(offset);
      _isBottomScrolling = false;
    });
  }

  @override
  void dispose() {
    _topController.dispose();
    _bottomController.dispose();
    super.dispose();
  }

  Widget buildList(String titlePrefix, ScrollController controller) {
    return ListView.builder(
      controller: controller,
      itemCount: 50,
      itemBuilder: (context, index) {
        return ListTile(
          title: Text('$titlePrefix Item ${index + 1}'),
          subtitle: Text('Subtitle ${index + 1}'),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Synchronized Scroll")),
      body: Column(
        children: [
          Expanded(child: buildList("Top", _topController)),
          Expanded(child: buildList("Bottom", _bottomController)),
        ],
      ),
    );
  }
}