import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:instagram_clone/widgets/uihelper.dart';

class Messagescreen extends StatelessWidget {
  TextEditingController searchController = TextEditingController();
  var feeds = [
    {'img': 'Profile Photo.png', 'name': 'joshva_L', 'Lastmsg': 'Have a nice day, bro!'},
    {
      'img': 'Profile Photo (1).png',
      'name': 'karennne',
      'Lastmsg': 'I heard this is a good movie, s…',
    },
    {
      'img': 'Profile Photo (2).png',
      'name': 'martini_rond',
      'Lastmsg': 'See you on the next meeting!',
    },
    {
      'img': 'Profile Photo (3).png',
      'name': 'andrewww_',
      'Lastmsg': 'Sounds good 😂😂😂',
    },
     {'img': 'Profile Photo.png', 'name': 'joshva_L', 'Lastmsg': 'Have a nice day, bro!'},
    {
      'img': 'Profile Photo (1).png',
      'name': 'karennne',
      'Lastmsg': 'I heard this is a good movie, s…',
    },
    {
      'img': 'Profile Photo (2).png',
      'name': 'martini_rond',
      'Lastmsg': 'See you on the next meeting!',
    },
    {
      'img': 'Profile Photo (3).png',
      'name': 'andrewww_',
      'Lastmsg': 'Sounds good 😂😂😂',
    },
   
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () {
       Navigator.pop(context);
        }, icon: Icon(CupertinoIcons.back)),
        title: Text(
          'Sujal_dave',
          style: TextStyle(
            fontSize: 16,
            color: Color(0XFFF9F9F9),
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.add, color: Colors.white, size: 28),
          ),
        ],
        centerTitle: true,
      ),
      body: Column(
        children: [
          Row(
            children: [
              SizedBox(height: 20),
              Container(width: MediaQuery.of(context).size.width,
                // height: MediaQuery.of(context).size.height,
                height: 40,
                // width: 350,
                decoration: BoxDecoration(
                  color: Color(0XFF262626),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 3),
                  child: Expanded(
                    child: TextField(
                      controller: SearchController(),
                      decoration: InputDecoration(
                        hintText: 'Search',
                        prefixIcon: Uihelper.CustomImage(imgurl: 'Search Icon.png'),
                        border: InputBorder.none,
                        hintStyle: TextStyle(
                          fontWeight: FontWeight.normal,
                          color: Color(0XFF8E8E93),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(
                    radius: 25,
                    backgroundImage: AssetImage(
                      'assets/images/${feeds[index]['img']}',
                    ),
                  ),
                  title: Text(
                    feeds[index]['name']!,
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    feeds[index]['Lastmsg']!,
                    style: TextStyle(fontSize: 13, color: Colors.grey),
                  ),
                  trailing: Uihelper.CustomImage(imgurl: 'Picture.png'),
                );
              },
              itemCount: feeds.length,
            ),
          ),
        ],
      ),
      floatingActionButton: SizedBox(
        height: 60,
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(backgroundColor: Color(0XFF121212)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [Uihelper.CustomImage(imgurl: 'Icon (2).png'),
            SizedBox(width: 10,),
            Text('Camera', style: TextStyle(fontSize: 13,color: Color(0XFF3897F0)),)],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
    );
  }
}
