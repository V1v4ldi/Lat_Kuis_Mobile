import 'package:flutter/material.dart';
import 'package:olah_data/data/game_store_data.dart';
import 'package:olah_data/screen/details_page.dart';
import 'package:olah_data/screen/login_page.dart';
import 'package:olah_data/screen/profile_page.dart';
import 'package:url_launcher/url_launcher.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.username});

  final String username;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Color steamColor = Color(0xff171a21);
  Color textColor = Colors.white;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: steamColor,
      appBar: AppBar(
        backgroundColor: steamColor,
        title: Text("Game Library", style: TextStyle(color: textColor)),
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
            icon: Icon(Icons.person, color: textColor),
          ),
          IconButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return LoginPage();
                  },
                ),
                (route) => false,
              );
            },
            icon: Icon(Icons.logout_outlined, color: textColor),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Halo ${widget.username}",
              style: TextStyle(color: textColor, fontSize: 24),
            ),
            SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                shrinkWrap: true,
                scrollDirection: Axis.vertical,
                itemBuilder: (context, index) {
                  return _gameStore(context, index);
                },
                itemCount: gameList.length,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _gameStore(BuildContext context, int index) {
    return InkWell(
      child: Column(
        children: [
          Image.network(gameList[index].imageUrls[0]),
          SizedBox(height: 16),
        ],
      ),
      onTap: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) {
              return DetailsPage(
                gameList: gameList[index],
                username: widget.username,
              );
            },
          ),
        );
      },
      onLongPress: () {
        showModalBottomSheet(
          backgroundColor: Color(0xff2a475e),
          isScrollControlled: true,
          context: context,
          builder: (BuildContext context) {
            return DraggableScrollableSheet(
              initialChildSize: 0.3,
              minChildSize: 0.2,
              maxChildSize: 0.6,
              expand: false,
              builder: (context, scrollController) {
                return Container(
                padding: const EdgeInsets.all(20),
                child: SingleChildScrollView(
                  controller: scrollController,
                  child: Column(
                  spacing: 8,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    //text
                    Image.network(gameList[index].imageUrls[0]),
                    Text(gameList[index].name, style: TextStyle(color: textColor, fontSize: 24, fontWeight: FontWeight.bold),),
                    Text(gameList[index].price, style: TextStyle(color: textColor, fontSize: 18,)),
                    Text(gameList[index].releaseDate, style: TextStyle(color: textColor, fontSize: 18,)),
                    MaterialButton(
                      child: Text(gameList[index].linkStore, style: TextStyle(color: textColor, fontSize: 18,)),
                      onPressed: () {
                        launchUrl(Uri.parse(gameList[index].linkStore));
                          },
                        ),
                      ],
                    ),
                  )
                );
              }
            );
          },
        );
      },
    );
  }
}
