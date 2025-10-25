import 'package:flutter/material.dart';
import 'package:instagram_clone/widgets/uihelper.dart';

class Followingscreen extends StatelessWidget {
 
 var feeds =[
    {'img':'one.png',
    'txt':'Oval liked 5 posts. 3h',
    'lasting':'Rectangle (1).png'

    },
    {'img':'two.png',
    'txt':'Karennne liked 7 posts. 3h',
    'lasting':'Rectangle (2).png'

    },
    {'img':'three.png',
    'txt':'david liked 11 posts. 3h',
    'lasting':'Rectangle (3).png'

    },
    {'img':'four.png',
    'txt':'thomas liked 5 posts. 3h',
    'lasting':'Rectangle (1).png'

    },
     {'img':'one.png',
    'txt':'Oval liked 5 posts. 3h',
    'lasting':'Rectangle (1).png'

    },
    {'img':'two.png',
    'txt':'Karennne liked 7 posts. 3h',
    'lasting':'Rectangle (2).png'

    },
    {'img':'three.png',
    'txt':'david liked 11 posts. 3h',
    'lasting':'Rectangle (3).png'

    },
    {'img':'four.png',
    'txt':'thomas liked 5 posts. 3h',
    'lasting':'Rectangle (1).png'

    },
  ];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(body:Padding(
        padding: const EdgeInsets.only(top: 20),
        child: Expanded(
          child: ListView.builder(itemCount: feeds.length,
            itemBuilder: (context, index){
            return ListTile(
              leading: Uihelper.CustomImage(imgurl:feeds[index]['img']!),
              title: Text(feeds[index]['txt']!),
              trailing: Uihelper.CustomImage(imgurl: feeds[index]['lasting']!),
            );
          }),
        ),
      ) );
  }
}