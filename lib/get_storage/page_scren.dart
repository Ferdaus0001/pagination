import 'package:flutter/material.dart';

class MySliverAppBarScreen extends StatelessWidget {
  const MySliverAppBarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // ✅ Sliver AppBar
          SliverAppBar(
actions: [
  Icon(Icons.book),
  Icon(Icons.book),
  Icon(Icons.book),
],

            backgroundColor: Colors.red,
            title: const Text("Sliver AppBar"),
            pinned: true,
            floating: true,
            expandedHeight: 200,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                color: Colors.blue,
                alignment: Alignment.center,
                child:   Column(
                  children: [
                    Text('Font'),
                    Text('Font'),
                    Text('Font'),
                    Text('Font'),
                    Text('Font'),
                    Text('Font'),
                  ],
                ),
              ),
            ),
          ),

          // ✅ Normal widgets inside Column (FIX)
          SliverToBoxAdapter(
            child: Column(
              children: [
                Container(
                  height: 150,
                  margin: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                Container(
                  height: 150,
                  margin: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.orange,
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                Container(
                  height: 150,
                  margin: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.orange,
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                Container(
                  height: 150,
                  margin: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.orange,
                    borderRadius: BorderRadius.circular(12),
                  ),
                ) ,
                Container(
                  height: 150,
                  margin: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.orange,
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(
                    "This is a normal widget under Column",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ],
            ),
          ),

          // ✅ Sliver List (optional example)

        ],
      ),
    );
  }
}
