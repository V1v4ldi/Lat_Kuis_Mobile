import 'package:flutter/material.dart';
import 'package:olah_data/models/game_store.dart';
import 'package:olah_data/screen/home_page.dart';
import 'package:olah_data/screen/profile_page.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:url_launcher/url_launcher.dart';

class DetailsPage extends StatelessWidget {
  const DetailsPage({
    super.key,
    required this.gameList,
    required this.username,
  });

  final GameStore gameList;
  final String username;

  @override
  Widget build(BuildContext context) {
    Color steamcolor = Color(0xff171a21);
    Color textcolor = Colors.white;
    String gametag = "";
    gametag = gameList.tags.join(",");
    return Scaffold(
      backgroundColor: steamcolor,
      appBar: AppBar(
        backgroundColor: steamcolor,
        title: Text(gameList.name, style: TextStyle(color: textcolor),),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return ProfilePage();
                  },
                ),
              );
            },
            icon: Icon(Icons.person, color: textcolor,),
          ),
          IconButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return HomePage(username: username);
                  },
                ),
                (route) => false,
              );
            },
            icon: Icon(Icons.arrow_back, color: textcolor,),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 15,
        children: [
          CarouselSlider(
            items: gameList.imageUrls.map((items) {
              return Image.network(items);
            }).toList(),
            options: CarouselOptions(height: 200, aspectRatio: 1 / 1),
          ),
          Text("About: ${gameList.about}", style: TextStyle(color: textcolor, fontSize: 20),),
          Text("Tags: ${gametag.replaceAll(",", " | ")}", style: TextStyle(color: textcolor, fontSize: 20),),
          Text("Price: ${gameList.price}", style: TextStyle(color: textcolor, fontSize: 20),),
          Text("Release Date: ${gameList.releaseDate}", style: TextStyle(color: textcolor, fontSize: 20),),
          Text("Review Average: ${gameList.reviewAverage}", style: TextStyle(color: textcolor, fontSize: 20),),
          Text("Review Count: ${gameList.reviewCount}", style: TextStyle(color: textcolor, fontSize: 20),),
          MaterialButton(
            child: Text(gameList.linkStore, style: TextStyle(color: textcolor, fontSize: 18,)),
            onPressed: () {
              launchUrl(Uri.parse(gameList.linkStore));
            },
          ),
        ],
      ),
    );
  }
}
