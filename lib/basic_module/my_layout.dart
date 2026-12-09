import 'package:carousel_slider_dots/carousel_slider_dots.dart';
import 'package:flutter/material.dart';
import 'clothes_list.dart';

class MyLayout extends StatefulWidget {
  const MyLayout({super.key});

  @override
  State<MyLayout> createState() => _MyLayoutState();
}

class _MyLayoutState extends State<MyLayout> {
  bool _isGrid = true;
  bool _autoPlay = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("MenXeo Store"),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: _buildTopMenu(),
        ),
        actions: [
          IconButton(
            tooltip: _autoPlay ? "Pause Auto-Play" : "Start Auto-Play",
            onPressed: () {
              setState(() {
                _autoPlay = !_autoPlay;
              });
            },
            icon: Icon(
              _autoPlay
                  ? Icons.notifications_active_outlined
                  : Icons.notifications_off_outlined,
            ),
          ),
          IconButton(
            tooltip: _isGrid ? "Switch to List View" : "Switch to Grid View",
            onPressed: () {
              setState(() {
                _isGrid = !_isGrid;
              });
            },
            icon: Icon(
              _isGrid ? Icons.grid_view_outlined : Icons.view_list_outlined,
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: _buildBody(),
      bottomNavigationBar: _buildBottomAppBar(),
    );
  }

  Widget _buildBottomAppBar() {
    return BottomAppBar(
      child: _buildBottomMenu(),
    );
  }

  Widget _buildBottomMenu() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: FilledButton(onPressed: () {}, child: const Text("Home")),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: FilledButton(onPressed: () {}, child: const Text("Menu")),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: FilledButton(onPressed: () {}, child: const Text("History")),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: FilledButton(onPressed: () {}, child: const Text("Payment")),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: FilledButton(onPressed: () {}, child: const Text("Order")),
          ),
        ],
      ),
    );
  }

  Widget _buildTopMenu() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: FilledButton(
              onPressed: () {},
              child: const Text("Collections"),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: FilledButton(
              onPressed: () {},
              child: const Text("Sports Wear"),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: FilledButton(
              onPressed: () {},
              child: const Text("Fall/Winter"),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: FilledButton(
              onPressed: () {},
              child: const Text("Smart Casual"),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    return _buildMainLayout();
  }

  Widget _buildMainLayout() {
    final List<Clothes> allItems = [
      ...popularClothes,
      ...topOutfitClothes,
      ...newArrivalClothes,
      ...favoriteClothes,
    ];

    return ListView(
      physics: const BouncingScrollPhysics(),
      children: [
        _buildSlideShowDot(allItems),
        _buildCircleStory(popularClothes),
        _isGrid
            ? _buildGridView(topOutfitClothes)
            : _buildListView(topOutfitClothes),
        _buildCircleStory(newArrivalClothes),
        _isGrid
            ? _buildGridView(favoriteClothes)
            : _buildListView(favoriteClothes),
      ],
    );
  }

  Widget _buildSlideShowDot(List<Clothes> items) {
    return SmoothCarousel.builder(
      indicator: const CarouselIndicatorOptions(
        spacing: 8,
        padding: EdgeInsets.symmetric(vertical: 8),
        style: SmoothDotIndicatorStyle(
          dotWidth: 7,
          dotHeight: 7,
        ),
      ),
      options: CarouselOptions(
        aspectRatio: 1.0,
        viewportFraction: 0.8,
        enlargeFactor: 0.1,
        autoPlay: _autoPlay,
        autoPlayInterval: const Duration(seconds: 4),
        enlargeCenterPage: true,
      ),
      itemCount: items.length,
      itemBuilder: (context, index, realIndex) {
        final item = items[index];
        return InkWell(
          onTap: () {
            Navigator.of(context).pushNamed('/detail', arguments: item);
          },
          child: Column(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    item.image,
                    fit: BoxFit.cover,
                    width: double.maxFinite,
                    alignment: Alignment.topCenter,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                item.title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCircleStory(List<Clothes> items) {
    return SizedBox(
      height: 175,
      child: ListView.builder(
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: InkWell(
              onTap: () {
                Navigator.of(context).pushNamed('/detail', arguments: item);
              },
              child: Column(
                children: [
                  ClipOval(
                    child: SizedBox(
                      width: 120,
                      height: 120,
                      child: Image.network(
                        item.image,
                        fit: BoxFit.cover,
                        alignment: Alignment.topCenter,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  SizedBox(
                    width: 120,
                    child: Text(
                      item.title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildGridView(List<Clothes> items) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 0.78,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return InkWell(
          onTap: () {
            Navigator.of(context).pushNamed('/detail', arguments: item);
          },
          child: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Column(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      item.image,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      alignment: Alignment.topCenter,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  item.title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildListView(List<Clothes> items) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(8),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return InkWell(
          onTap: () {
            Navigator.of(context).pushNamed('/detail', arguments: item);
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: SizedBox(
                    height: 200,
                    width: double.infinity,
                    child: Image.network(
                      item.image,
                      fit: BoxFit.cover,
                      alignment: Alignment.topCenter,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  item.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}