import 'package:flutter/material.dart';

class PostScreen extends StatelessWidget {
  List feeds =[
    {'img':'https://th.bing.com/th/id/OIP.y5sI5nn9gOg0PZHFgw4iLAHaFj?w=220&h=180&c=7&r=0&o=7&dpr=1.3&pid=1.7&rm=3'},
    {'img':'https://th.bing.com/th/id/OIP.cNSbI9obHyKD4_vkDoVcOQHaEK?w=308&h=180&c=7&r=0&o=7&dpr=1.3&pid=1.7&rm=3'},
    {'img':'https://th.bing.com/th/id/OIP.HxV79tFMPfBAIo0BBF-sOgHaEy?w=285&h=180&c=7&r=0&o=7&dpr=1.3&pid=1.7&rm=3'},{'img':'https://th.bing.com/th/id/OIP.y5sI5nn9gOg0PZHFgw4iLAHaFj?w=220&h=180&c=7&r=0&o=7&dpr=1.3&pid=1.7&rm=3'},
    {'img':'https://th.bing.com/th/id/OIP.cNSbI9obHyKD4_vkDoVcOQHaEK?w=308&h=180&c=7&r=0&o=7&dpr=1.3&pid=1.7&rm=3'},
    {'img':'https://th.bing.com/th/id/OIP.HxV79tFMPfBAIo0BBF-sOgHaEy?w=285&h=180&c=7&r=0&o=7&dpr=1.3&pid=1.7&rm=3'},
 {'img':'https://th.bing.com/th/id/OIP.y5sI5nn9gOg0PZHFgw4iLAHaFj?w=220&h=180&c=7&r=0&o=7&dpr=1.3&pid=1.7&rm=3'},
    {'img':'https://th.bing.com/th/id/OIP.cNSbI9obHyKD4_vkDoVcOQHaEK?w=308&h=180&c=7&r=0&o=7&dpr=1.3&pid=1.7&rm=3'},
    {'img':'https://th.bing.com/th/id/OIP.HxV79tFMPfBAIo0BBF-sOgHaEy?w=285&h=180&c=7&r=0&o=7&dpr=1.3&pid=1.7&rm=3'}
 
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GridView.builder(
        gridDelegate:
         SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
        ),
        itemCount: feeds.length,
        itemBuilder:(context,index){
          return Container(height: 124,
          width: 124,child:Image.network(feeds[index]['img']!,fit: BoxFit.cover,) ,);
        }
 

       
      ),
    );
  }
}
