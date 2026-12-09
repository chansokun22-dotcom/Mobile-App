import 'package:flutter/material.dart';
import 'clothes_list.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  Widget build(BuildContext context) {
    final item = ModalRoute.of(context)!.settings.arguments as Clothes;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Screen"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              item.image,
              height: 360,
              width: double.infinity,
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.checkroom), // Clothing icon instead of food_bank
              title: Text(
                item.title,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
          ),
          Card(
            child: ListTile(
              leading: Text(
                "៛",
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              title: Text(
                "${(item.price * 4100).toStringAsFixed(0)} រៀល",
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
          ),
          Card(
            child: ListTile(
              leading: Text(
                "\$",
                style: Theme.of(context).textTheme.titleLarge,
              ),
              title: Text(
                "${item.price}",
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
          ),
        ],
      ),
    );
  }
}