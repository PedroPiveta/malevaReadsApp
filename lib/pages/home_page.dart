import 'package:flutter/material.dart';
import 'package:maleva_reads/components/book_card.dart';
import 'package:maleva_reads/widgets/custom_app_bar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(horizontalPadding: 16.0),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  BookCard(
                    imageUrl:
                        "https://covers.openlibrary.org/b/id/10558358-M.jpg",
                    title: "Sample Book",
                    author: "Author Name",
                    rating: 4.5,
                    publishedYear: 2020,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
