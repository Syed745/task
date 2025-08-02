import 'package:task/view/home/favorite_screen/widget/favorite_tile.dart';
import 'package:flutter/material.dart';
import 'package:task/model/procduct_detail.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FavouritesScreen extends StatefulWidget {
  final List<ProcductDetail> favourites;

  const FavouritesScreen({super.key, required this.favourites});

  @override
  State<FavouritesScreen> createState() => _FavouritesScreenState();
}

class _FavouritesScreenState extends State<FavouritesScreen> {
  late List<ProcductDetail> favList;

  @override
  void initState() {
    super.initState();
    favList = widget.favourites;
  }

  void removeItem(ProcductDetail product) {
    setState(() {
      favList.remove(product);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favourites',
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Search Box
          Padding(
            padding: const EdgeInsets.only(left: 15, right: 15).r,
            child: TextField(
              decoration: InputDecoration(
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 16).r,
                prefixIcon: const Icon(Icons.search),
                hintText: 'Search favourites',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8).r,
                ),
              ),
              onChanged: (value) {
                setState(() {
                  favList = widget.favourites
                      .where((item) => item.title
                          .toLowerCase()
                          .contains(value.toLowerCase()))
                      .toList();
                });
              },
            ),
          ),

          // Results
          Expanded(
            child: favList.isEmpty
                ? const Center(child: Text("No favourites yet!"))
                : ListView.builder(
                    itemCount: favList.length,
                    itemBuilder: (context, index) {
                      return FavouriteItemCard(
                        product: favList[index],
                        onRemove: () => removeItem(favList[index]),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
