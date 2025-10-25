import 'package:flutter/material.dart';
import 'package:instagram_clone/screens/messages/messagescreen.dart';
import 'package:instagram_clone/widgets/uihelper.dart';

class Homescreen extends StatelessWidget {
  var feeds = [
     {'img': 'assets/images/4.jpg', 'name': 'Your story'},
      {'img':'assets/images/5.jpg', 'name': ' michel thomas'},
       {'img': 'assets/images/6.jpg', 'name': 'karnakaran'},
        {'img': 'assets/images/3.jpg', 'name': 'david'},
         {'img': 'assets/images/2.jpg', 'name': 'karan'},
          {'img': 'assets/images/1.jpg', 'name': ' Jack'},
           {'img': 'assets/images/4.jpg', 'name': 'tovino'},
            {'img': 'assets/images/5.jpg', 'name': ' bharath'},
    
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 88,
        backgroundColor: Color(0XFF121212),
        leading: Uihelper.CustomImage(imgurl: 'Camera Icon.png'),
        title: Uihelper.CustomImage(imgurl: 'Instagram Logo.png'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {},
            icon: Uihelper.CustomImage(imgurl: 'IGTV.png'),
          ),
          IconButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>Messagescreen()));
            },
            icon: Uihelper.CustomImage(imgurl: 'Messanger (1).png'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 120,
              // height: 80,
              child: Padding(
                padding: const EdgeInsets.only(left: 10),
                child: ListView.builder(
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(left: 5),
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius: 40,
                            foregroundImage: AssetImage(
                              feeds[index]['img']!
                            ),
                          ),SizedBox(height: 10,),
                          Text(
                        feeds[index]['name']!,
                        style: TextStyle(fontSize: 12,color: Colors.white),
                        
                      ),
        
                        ],
                      ),
                    );
                  },
                  itemCount: feeds.length,
                  scrollDirection: Axis.horizontal,
                ),
              ),
            ),
           
            Container(height: 54,
            width: double.infinity,
        
            color: Colors.black12,
            child: ListTile(
        leading: Uihelper.CustomImage(imgurl: 'Oval.png'),
        title: Text('joshua_I', style: TextStyle(fontSize: 13, color: Color(0XFFF9F9F9)),),
        subtitle: Text('Tokyo, Japan',style:  TextStyle(fontSize: 11,color: Color(0XFFF9F9F9)),),
        trailing: Uihelper.CustomImage(imgurl: 'More Icon.png'),
            ),),
            SizedBox(height: 8,),
            Container(
        height: 300,
        width: double.infinity,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(),
        child: Image.asset('assets/images/Rectangle.png',fit: BoxFit.cover,),
            ),
            SizedBox(height: 20,),
            Row(children: [
        SizedBox(width: 20,),
        
        Uihelper.CustomImage(imgurl: 'Like.png'),
        SizedBox(width: 20,),
        Uihelper.CustomImage(imgurl: 'Comment.png'),
        SizedBox(width: 20,),
        Uihelper.CustomImage(imgurl: 'Messanger.png'),
        SizedBox(width: 200,),
        Uihelper.CustomImage(imgurl: 'Save.png'),
            ],),
            SizedBox(height: 10,),
            Row(
        
        children: [SizedBox(width: 20,),
        Uihelper.CustomImage(imgurl: 'Oval.png'),
        SizedBox(width: 5,),
        Text('Liked by craiq_love and 44,766 other',style: TextStyle(fontSize: 13,color: Color(0XFFF9F9F9)),)
        
        ],
            ),
            SizedBox(width: 20,),
            Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [ SizedBox(width: 15,) ,Text('joushva_l',style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Color(0XFFF9F9F9)),),
            ],
            ),Row(mainAxisAlignment: MainAxisAlignment.start,
            children: [SizedBox(width: 15,),Text('The game in india was amazing and I want to share some images',style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Color(0XFFF9F9F9)),),],)
          
        
          ],
        ),
      ),
    );
  }
}
