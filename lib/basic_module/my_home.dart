import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

const String pic1 =
    'https://www.superherotoystore.com/cdn/shop/articles/Doctor_Doom_551x.jpg?v=1471681862';

const String pic2 =
    'https://numuniversity.com/wp-content/uploads/2025/08/cropped-NUM-Logo-oiriginal-1.png';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: _buildAppBar(),
      drawer: _buildDrawer(),
      endDrawer: _buildEndDrawer(),
      body: _buildBody(),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      leading: IconButton(
        onPressed: () {
          _scaffoldKey.currentState!.openDrawer();
        },
        icon: CachedNetworkImage(imageUrl: pic2),
      ),
      title: Text(
        'កម្មវិធីខ្មែរ',
        style: GoogleFonts.moulpali(),
      ),
      actions: [
        IconButton(
          onPressed: () {},
          icon: const Icon(CupertinoIcons.share),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(CupertinoIcons.settings),
        ),
        IconButton(
          onPressed: () {
            // _scaffoldKey.currentState!.openDrawer();
          },
          icon: const FaIcon(FontAwesomeIcons.twitch),
        ),
        IconButton(
          onPressed: () {
            _scaffoldKey.currentState!.openEndDrawer();
          },
          icon: const Icon(Icons.more_vert),
        ),
      ],
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(
              color: Colors.white,
            ),
            child: Center(
              child: CachedNetworkImage(
                imageUrl: pic2,
                placeholder: (_, __) => const CircularProgressIndicator(),
                errorWidget: (_, __, ___) => const Icon(Icons.error),
              ),
            ),
          ),
          ListTile(
            leading: const FaIcon(FontAwesomeIcons.house, size: 18),
            title: const Text('Home'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const FaIcon(FontAwesomeIcons.phone, size: 18),
            title: const Text('Contact'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const FaIcon(FontAwesomeIcons.locationDot, size: 18),
            title: const Text('Location'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CachedNetworkImage(
                imageUrl:
                    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR5m4reu0Mlj6uImKiyP2X1Avqgh1ibcF0H9PKCzdQa2CmrNfYnjdUefdQo&s=10',
                fit: BoxFit.cover,
                placeholder: (_, __) =>
                    Container(height: 150, color: Colors.orange.shade100),
                errorWidget: (_, __, ___) => Container(
                  height: 150,
                  color: Colors.orange,
                  child: const Center(
                    child: Text(
                      'Promo Image',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Center(
            child: Text(
              'version 1.0.0',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildEndDrawer() {
    return Drawer(
      child: CachedNetworkImage(
        imageUrl: pic1,
        fit: BoxFit.cover,
        placeholder: (_, __) =>
            const Center(child: CircularProgressIndicator()),
        errorWidget: (_, __, ___) => const Center(child: Icon(Icons.error)),
      ),
    );
  }

  Widget _buildBody() {
    return Center(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: CachedNetworkImage(
          imageUrl: pic1,
          fit: BoxFit.cover,
          height: 600,
          width: 300,
          placeholder: (_, __) => Container(color: Colors.grey),
          errorWidget: (_, __, ___) => Container(color: Colors.grey.shade800),
        ),
      ),
    );
  }
}