import 'package:flutter/material.dart';

class BookCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String author;
  final double rating;
  final int publishedYear;
  final double? width;

  const BookCard({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.author,
    required this.rating,
    required this.publishedYear,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.0),
        color: Theme.of(context).colorScheme.surface,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.all(Radius.circular(12.0)),
            child: Image.network(
              imageUrl,
              fit: BoxFit.cover,
              width: width,
              height: 220,
            ),
          ),
          SizedBox(height: 8.0),
          Text(
            title,
            style: TextStyle(
              fontSize: 16.0,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          Text(
            author,
            style: TextStyle(
              fontSize: 14.0,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          Row(
            children: [
              Icon(
                Icons.star,
                size: 14.0,
                color: Theme.of(context).colorScheme.primary,
              ),
              SizedBox(width: 4.0),
              Text("$rating"),
              SizedBox(width: 8.0),

              Text("|"),

              SizedBox(width: 8.0),

              Icon(
                Icons.calendar_today,
                size: 14.0,
                color: Theme.of(context).colorScheme.primary,
              ),
              SizedBox(width: 4.0),
              Text("$publishedYear"),
            ],
          ),
        ],
      ),
    );
  }
}
