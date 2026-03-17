import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class Homescreen extends StatelessWidget{
  const Homescreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     
      
      backgroundColor: Colors.lightBlueAccent.withOpacity(0.3),
      body: SafeArea(child: SingleChildScrollView(
        child: Column(
          children: [
            headericons(),
            SizedBox(height: 10,),
            headerslider(),
            SizedBox(height: 15,),
            tapbar(),
            SizedBox(height: 18,),
            Lowerslider(context),
            








            
        
          ],
        ),
      )),
      bottomNavigationBar: Bottom(),
      
    );
  }

Widget Bottom(){
  return GNav(
           rippleColor: Colors.orangeAccent,
           hoverColor: Colors.white12,
           tabBackgroundColor: Colors.orange.withOpacity(0.7),
             padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10), 
          selectedIndex: 0,
          color: Colors.white,
          haptic: true,
          iconSize: 40,
          activeColor: Colors.deepPurple,
          // tabActiveBorder: ,
         
          
          backgroundColor: Colors.blueGrey,
          tabs: [
          GButton(icon: Icons.home,text: 'Home',),
          GButton(icon: Icons.videocam_sharp,text: 'Trailer',),
          GButton(icon: Icons.favorite,text: 'Whitelsited',),
          GButton(icon: Icons.person,text: 'Account',),
          
        
        ]);
}


Widget headericons(){
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceAround,
    children: [
      Icon(Icons.tune,color: Colors.white,size: 30,),
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text('Popcorn-Movies',style: GoogleFonts.aboreto(
          textStyle: TextStyle(
            fontSize: 20,
            color: Colors.white,
            fontWeight: FontWeight.bold
          )
        ),),
      ),
       Icon(Icons.notifications,color: Colors.white,size: 30,),

    ],
  );
}

Widget headerslider(){
  final List<Map<String, dynamic>> trendingMovies = [
  {
    'name': 'The Dark Knight',
    'image': 'assets/images/dark.jpeg',
    'rating': '9.0',
    'type': 'Action | Crime | Drama',
    'duration': '2h 32m',
    'description': 'When the menace known as the Joker wreaks havoc and chaos on the people of Gotham.',
  },
  {
    'name': 'Inception',
    'image': 'assets/images/Inception.jpeg',
    'rating': '8.8',
    'type': 'Sci-Fi | Action | Adventure',
    'duration': '2h 28m',
    'description': 'A thief who steals corporate secrets through the use of dream-sharing technology.',
  },
  {
    'name': 'Interstellar',
    'image': 'assets/images/Interstellar.jpeg',
    'rating': '8.7',
    'type': 'Sci-Fi | Drama | Adventure',
    'duration': '2h 49m',
    'description': 'A team of explorers travel through a wormhole in space in an attempt to ensure humanity survival.',
  },
  {
    'name': 'Avatar: The Way of Water',
    'image': 'assets/images/Avatar.jpeg',
    'rating': '7.6',
    'type': 'Action | Adventure | Sci-Fi',
    'duration': '3h 12m',
    'description': 'Jake Sully lives with his newfound family formed on the extrasolar moon Pandora.',
  },
  {
    'name': 'Spider-Man: No Way Home',
    'image': 'assets/images/Spider-Man.jpeg',
    'rating': '8.2',
    'type': 'Action | Adventure | Fantasy',
    'duration': '2h 28m',
    'description': 'Peter Parker is unmasked and no longer able to separate his normal life from the high-stakes of being a super-hero.',
  },
];
  return  CarouselSlider(
  options: CarouselOptions(
    height: 250.0,
    autoPlay: true,
    enlargeCenterPage: true,
    aspectRatio: 16/9,
    viewportFraction: 0.8,
  ),
  items: trendingMovies.map((movie) {
    return Builder(
      builder: (BuildContext context) {
        return Container(
          width: MediaQuery.of(context).size.width,
          margin: const EdgeInsets.symmetric(horizontal: 5.0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            image: DecorationImage(
              image: NetworkImage(movie['image']), // Direct URL handling
              fit: BoxFit.fitWidth,
            ),
          ),
          child: Stack(
            children: [
              // Bottom Gradient for text visibility
              Positioned(
                bottom: 0,
                child: Container(
                  padding: const EdgeInsets.all(15),
                  width: MediaQuery.of(context).size.width * 0.8,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    gradient: LinearGradient(
                      colors: [Colors.transparent, const Color.fromARGB(221, 46, 56, 56)],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        movie['name'],
                        style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        "${movie['type']} • ${movie['duration']}",
                        style: const TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 16),
                          Text(" ${movie['rating']}", style: const TextStyle(color: Colors.white)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }).toList(),
);
}Widget tapbar() {
  return DefaultTabController(
    length: 5,
    
    child: Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      // Pura TabBar ka background (optional padding ke liye)
      child: TabBar(
        isScrollable: true,
        dividerColor: Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        
        // --- SELECTED TAB STYLE ---
        labelColor: Colors.white,
        tabAlignment: TabAlignment.start,
        indicatorSize: TabBarIndicatorSize.tab,
        indicator: BoxDecoration(
          color: Colors.orange, // Selected box orange
          borderRadius: BorderRadius.circular(12),
        ),
        
        // --- UNSELECTED TAB STYLE ---
        unselectedLabelColor: Colors.white70,
        // Yahan hum unselected tabs ko grey boxes mein dikhane ke liye indicator ka wait nahi karenge
        // Balkay tabs ke andar hi styling add karenge
        
        tabs: [
          _buildTab('Trending'),
          _buildTab('Action'),
          _buildTab('Comedy'),
          _buildTab('Drama'),
          _buildTab('Horror'),
        ],
      ),
    ),
  );
}

// Custom Tab helper taake code saaf rahe
Widget _buildTab(String label) {
  return Tab(
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey.withOpacity(0.2), // Unselected Grey Boxes
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(label),
    ),
  );
}


  
  Widget Lowerslider(BuildContext context) {
    // Aapki provided list
    final List<Map<String, dynamic>> trendingMovies = [
      {
        'name': 'The Dark Knight',
        'image': 'assets/images/dark.jpeg',
        'rating': '9.0',
        'type': 'Action | Crime | Drama',
        'duration': '2h 32m',
        'description': 'When the menace known as the Joker wreaks havoc and chaos on the people of Gotham.',
      },
      {
        'name': 'Inception',
        'image': 'assets/images/Inception.jpeg',
        'rating': '8.8',
        'type': 'Sci-Fi | Action | Adventure',
        'duration': '2h 28m',
        'description': 'A thief who steals corporate secrets through the use of dream-sharing technology.',
      },
      {
        'name': 'Interstellar',
        'image': 'assets/images/Interstellar.jpeg',
        'rating': '8.7',
        'type': 'Sci-Fi | Drama | Adventure',
        'duration': '2h 49m',
        'description': 'A team of explorers travel through a wormhole in space in an attempt to ensure humanity survival.',
      },
      {
        'name': 'Avatar: The Way of Water',
        'image': 'assets/images/Avatar.jpeg',
        'rating': '7.6',
        'type': 'Action | Adventure | Sci-Fi',
        'duration': '3h 12m',
        'description': 'Jake Sully lives with his newfound family formed on the extrasolar moon Pandora.',
      },
      {
        'name': 'Spider-Man: No Way Home',
        'image': 'assets/images/Spider-Man.jpeg',
        'rating': '8.2',
        'type': 'Action | Adventure | Fantasy',
        'duration': '2h 28m',
        'description': 'Peter Parker is unmasked and no longer able to separate his normal life from the high-stakes of being a super-hero.',
      },
    ];

    // List ko reverse karna
    final reversedMovies = trendingMovies.reversed.toList();

    return CarouselSlider(
      options: CarouselOptions(
        height: 450.0, // Height zyada rakhi hai jaisa aap ne manga
        enlargeCenterPage: true,
        enlargeStrategy: CenterPageEnlargeStrategy.scale,
        autoPlay: false,
        aspectRatio: 0.8, // Portrait look ke liye
        viewportFraction: 0.72, // Screen coverage
      ),
      items: reversedMovies.map((movie) {
        return Builder(
          builder: (BuildContext context) {
            return Container(
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.5),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  )
                ],
                image: DecorationImage(
                  image: AssetImage(movie['image']),
                  fit: BoxFit.contain,
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.1),
                      Colors.black.withOpacity(0.9),
                      Colors.black,
                    ],
                  ),
                ),
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      movie['name'],
                      style: GoogleFonts.bebasNeue(
                        fontSize: 32,
                        color: Colors.white,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.orange, size: 20),
                        const SizedBox(width: 5),
                        Text(
                          movie['rating'],
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 15),
                        Text(
                          movie['duration'],
                          style: const TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      movie['type'],
                      style: const TextStyle(color: Colors.orange, fontSize: 13),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      movie['description'],
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                        color: Colors.white60,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            );
          },
        );
      }).toList(),
    );
  }
}
