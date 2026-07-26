import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

// ==================== HOME PAGE ====================

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Where do',
                        style: TextStyle(
                            fontSize: 28, fontWeight: FontWeight.bold)),
                    Text('you want to go ?',
                        style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1B6B4A))),
                  ],
                ),
              ),
              SizedBox(height: 16),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                      color: Color(0xFFF0F0F0),
                      borderRadius: BorderRadius.circular(30)),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: 'find a place to stay',
                              hintStyle: TextStyle(color: Colors.grey)),
                        ),
                      ),
                      Icon(Icons.search, color: Colors.grey),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 24),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text('Category',
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              SizedBox(height: 12),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CategoryItem(emoji: '🏠', label: 'House'),
                    CategoryItem(emoji: '⛺', label: 'Camp'),
                    CategoryItem(emoji: '🏡', label: 'Villa'),
                    CategoryItem(emoji: '🏨', label: 'Hotel'),
                  ],
                ),
              ),
              SizedBox(height: 24),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text('Popular',
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              SizedBox(height: 12),
              SizedBox(
                height: 190,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.only(left: 20),
                  children: [
                    PopularCard(
                        imageUrl:
                            'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?w=400',
                        name: 'Royal Hotel Bogor',
                        rating: '4.9'),
                    SizedBox(width: 12),
                    PopularCard(
                        imageUrl:
                            'https://images.unsplash.com/photo-1571896349842-33c89424de2d?w=400',
                        name: 'Bumi katulampa',
                        rating: '4.9'),
                    SizedBox(width: 12),
                    PopularCard(
                        imageUrl:
                            'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=400',
                        name: 'Villa Sawah',
                        rating: '4.9'),
                    SizedBox(width: 20),
                  ],
                ),
              ),
              SizedBox(height: 24),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text('Nearby residence',
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              SizedBox(height: 12),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => DetailPage())),
                        child: NearbyCard(
                            imageUrl:
                                'https://images.unsplash.com/photo-1478827536114-da961b7f86d2?w=400',
                            name: 'Camp Batu Gede',
                            showHeart: true),
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: NearbyCard(
                          imageUrl:
                              'https://images.unsplash.com/photo-1537633552985-df8429e8048b?w=400',
                          name: 'Camp bulu cai',
                          showHeart: false),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Color(0xFF1B6B4A),
        unselectedItemColor: Colors.grey,
        currentIndex: 0,
        onTap: (index) {
          if (index == 2)
            Navigator.push(
                context, MaterialPageRoute(builder: (context) => MapPage()));
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.map_outlined), label: ''),
          BottomNavigationBarItem(
              icon: Icon(Icons.chat_bubble_outline), label: ''),
        ],
      ),
    );
  }
}

class CategoryItem extends StatelessWidget {
  final String emoji;
  final String label;
  CategoryItem({required this.emoji, required this.label});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 65,
          height: 65,
          decoration:
              BoxDecoration(color: Color(0xFFEEF7F2), shape: BoxShape.circle),
          child: Center(child: Text(emoji, style: TextStyle(fontSize: 30))),
        ),
        SizedBox(height: 6),
        Text(label, style: TextStyle(fontSize: 13)),
      ],
    );
  }
}

class PopularCard extends StatelessWidget {
  final String imageUrl;
  final String name;
  final String rating;
  PopularCard(
      {required this.imageUrl, required this.name, required this.rating});
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: SizedBox(
        width: 160,
        height: 190,
        child: Stack(
          children: [
            Image.network(imageUrl,
                width: 160,
                height: 190,
                fit: BoxFit.cover,
                errorBuilder: (c, e, s) => Container(
                    width: 160,
                    height: 190,
                    color: Colors.grey[300],
                    child: Icon(Icons.image))),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                  height: 80,
                  decoration: BoxDecoration(
                      gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [Colors.black87, Colors.transparent]))),
            ),
            Positioned(
              top: 10,
              left: 10,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                    color: Color(0xFF1B6B4A),
                    borderRadius: BorderRadius.circular(20)),
                child: Row(children: [
                  Icon(Icons.star, color: Colors.white, size: 12),
                  SizedBox(width: 3),
                  Text(rating,
                      style: TextStyle(color: Colors.white, fontSize: 11))
                ]),
              ),
            ),
            Positioned(
                bottom: 12,
                left: 10,
                child: Text(name,
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.bold))),
          ],
        ),
      ),
    );
  }
}

class NearbyCard extends StatelessWidget {
  final String imageUrl;
  final String name;
  final bool showHeart;
  NearbyCard(
      {required this.imageUrl, required this.name, required this.showHeart});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
                color: Colors.black12, blurRadius: 8, offset: Offset(0, 3))
          ]),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                child: Image.network(imageUrl,
                    height: 120,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (c, e, s) => Container(
                        height: 120,
                        color: Colors.grey[300],
                        child: Icon(Icons.image))),
              ),
              if (showHeart)
                Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                          color: Colors.white, shape: BoxShape.circle),
                      child: Icon(Icons.favorite, color: Colors.red, size: 14),
                    )),
            ],
          ),
          Padding(
              padding: EdgeInsets.all(8),
              child: Text(name,
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600))),
        ],
      ),
    );
  }
}

// ==================== DETAIL PAGE ====================

class DetailPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      Image.network(
                          'https://images.unsplash.com/photo-1613977257363-707ba9348227?w=800',
                          height: 340,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (c, e, s) => Container(
                              height: 340,
                              color: Colors.grey[300],
                              child: Icon(Icons.image,
                                  size: 60, color: Colors.grey))),
                      Positioned(
                        top: 45,
                        left: 16,
                        child: GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Container(
                              padding: EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                  color: Colors.white, shape: BoxShape.circle),
                              child: Icon(Icons.arrow_back_ios_new, size: 18)),
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Transform.translate(
                      offset: Offset(0, -20),
                      child: Container(
                        padding: EdgeInsets.all(14),
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(color: Colors.black12, blurRadius: 8)
                            ]),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(children: [
                                    Text('Daebak Hotel',
                                        style: TextStyle(
                                            fontSize: 17,
                                            fontWeight: FontWeight.bold)),
                                    SizedBox(width: 8),
                                    Icon(Icons.favorite,
                                        color: Colors.red, size: 18),
                                  ]),
                                  SizedBox(height: 4),
                                  Row(children: [
                                    Icon(Icons.location_on,
                                        color: Color(0xFF1B6B4A), size: 14),
                                    SizedBox(width: 4),
                                    Text('Cisarua, Bogor',
                                        style: TextStyle(
                                            color: Colors.grey, fontSize: 13)),
                                  ]),
                                ],
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 10),
                              decoration: BoxDecoration(
                                  color: Color(0xFF1B6B4A),
                                  borderRadius: BorderRadius.circular(30)),
                              child: Column(children: [
                                Text('Rp 300.000',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 13,
                                        fontWeight: FontWeight.bold)),
                                Text('/day',
                                    style: TextStyle(
                                        color: Colors.white70, fontSize: 11)),
                              ]),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Text('Features',
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1B6B4A))),
                  ),
                  SizedBox(height: 14),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        FeatureItem(icon: Icons.wifi, label: 'Free Wifi'),
                        FeatureItem(icon: Icons.bed, label: '3 Beds'),
                        FeatureItem(icon: Icons.restaurant, label: 'Food'),
                      ],
                    ),
                  ),
                  SizedBox(height: 24),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Text('About',
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1B6B4A))),
                  ),
                  SizedBox(height: 10),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      'elementum tempus egestas sed sed risus pretium quam vulputate dignissim suspendisse in est ante in nibh mauris cursus',
                      style: TextStyle(
                          fontSize: 14, color: Colors.black54, height: 1.6),
                    ),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(color: Colors.white, boxShadow: [
              BoxShadow(
                  color: Colors.black12, blurRadius: 8, offset: Offset(0, -2))
            ]),
            child: Row(
              children: [
                Text('Rp 300.000',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1B6B4A))),
                SizedBox(width: 10),
                Container(
                    padding: EdgeInsets.all(9),
                    decoration: BoxDecoration(
                        color: Color(0xFFEEF7F2),
                        borderRadius: BorderRadius.circular(30)),
                    child: Icon(Icons.person_outline,
                        color: Color(0xFF1B6B4A), size: 20)),
                SizedBox(width: 8),
                Container(
                    padding: EdgeInsets.all(9),
                    decoration: BoxDecoration(
                        color: Color(0xFFEEF7F2),
                        borderRadius: BorderRadius.circular(30)),
                    child: Icon(Icons.chat_bubble_outline,
                        color: Color(0xFF1B6B4A), size: 20)),
                SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF1B6B4A),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30)),
                        padding: EdgeInsets.symmetric(vertical: 14)),
                    child: Text('Book Now',
                        style: TextStyle(color: Colors.white, fontSize: 15)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class FeatureItem extends StatelessWidget {
  final IconData icon;
  final String label;
  FeatureItem({required this.icon, required this.label});
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20),
        SizedBox(width: 6),
        Text(label, style: TextStyle(fontSize: 14)),
      ],
    );
  }
}

// ==================== MAP PAGE ====================

class MapPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('My Location',
                    style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2D3142))),
                SizedBox(width: 8),
                Icon(Icons.anchor, size: 22, color: Color(0xFF2D3142)),
              ],
            ),
            SizedBox(height: 6),
            Text('Desa Cibedug - Kec. Ciawi - Kab. Bogor',
                style: TextStyle(fontSize: 13, color: Colors.grey)),
            SizedBox(height: 14),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Stack(
                    children: [
                      // Google Maps widget
                      GoogleMap(
                        initialCameraPosition: CameraPosition(
                          target: LatLng(-6.5971, 106.8060),
                          zoom: 14,
                        ),
                        markers: {
                          Marker(
                            markerId: MarkerId('hotel'),
                            position: LatLng(-6.5821, 106.8060),
                            infoWindow: InfoWindow(title: 'Daebak Hotel'),
                          ),
                          Marker(
                            markerId: MarkerId('user'),
                            position: LatLng(-6.6071, 106.8100),
                            infoWindow: InfoWindow(title: 'Mi ubicacion'),
                            icon: BitmapDescriptor.defaultMarkerWithHue(
                                BitmapDescriptor.hueGreen),
                          ),
                        },
                      ),
                      // Bottom card (encima del mapa)
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Container(
                          margin: EdgeInsets.all(10),
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: [
                              BoxShadow(
                                  color: Colors.black26,
                                  blurRadius: 12,
                                  offset: Offset(0, 4))
                            ],
                          ),
                          child: Row(
                            children: [
                              Stack(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Image.network(
                                        'https://images.unsplash.com/photo-1613977257363-707ba9348227?w=300',
                                        width: 110,
                                        height: 90,
                                        fit: BoxFit.cover,
                                        errorBuilder: (c, e, s) => Container(
                                            width: 110,
                                            height: 90,
                                            color: Colors.grey[300],
                                            child: Icon(Icons.image))),
                                  ),
                                  Positioned(
                                    bottom: 6,
                                    left: 6,
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 6, vertical: 3),
                                      decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(10)),
                                      child: Row(children: [
                                        Icon(Icons.location_on,
                                            size: 10, color: Color(0xFF1B6B4A)),
                                        SizedBox(width: 2),
                                        Text('1.5 KM',
                                            style: TextStyle(
                                                fontSize: 10,
                                                fontWeight: FontWeight.bold))
                                      ]),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Daebak Hotel',
                                        style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold)),
                                    SizedBox(height: 6),
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 8, vertical: 4),
                                      decoration: BoxDecoration(
                                          color: Color(0xFF1B6B4A),
                                          borderRadius:
                                              BorderRadius.circular(20)),
                                      child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(Icons.star,
                                                color: Colors.white, size: 12),
                                            SizedBox(width: 4),
                                            Text('4.9',
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 12))
                                          ]),
                                    ),
                                    SizedBox(height: 8),
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 12, vertical: 7),
                                      decoration: BoxDecoration(
                                          color: Color(0xFFEEF7F2),
                                          borderRadius:
                                              BorderRadius.circular(20),
                                          border: Border.all(
                                              color: Color(0xFF1B6B4A))),
                                      child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(Icons.anchor,
                                                size: 14,
                                                color: Color(0xFF1B6B4A)),
                                            SizedBox(width: 6),
                                            Text('Set Location',
                                                style: TextStyle(
                                                    fontSize: 13,
                                                    color: Color(0xFF1B6B4A),
                                                    fontWeight:
                                                        FontWeight.w600)),
                                          ]),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 8),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Color(0xFF1B6B4A),
        unselectedItemColor: Colors.grey,
        currentIndex: 2,
        onTap: (index) {
          if (index == 0) Navigator.pop(context);
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.map_outlined), label: ''),
          BottomNavigationBarItem(
              icon: Icon(Icons.chat_bubble_outline), label: ''),
        ],
      ),
    );
  }
}

class MapMarker extends StatelessWidget {
  final IconData icon;
  MapMarker({required this.icon});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: Color(0xFF1B6B4A),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 3),
        boxShadow: [
          BoxShadow(
              color: Color(0xFF1B6B4A).withOpacity(0.4),
              blurRadius: 10,
              spreadRadius: 4)
        ],
      ),
      child: Icon(icon, color: Colors.white, size: 20),
    );
  }
}
