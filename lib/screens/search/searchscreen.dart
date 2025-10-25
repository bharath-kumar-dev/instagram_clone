import 'package:flutter/material.dart';
import 'package:instagram_clone/widgets/uihelper.dart';

class Searchscreen extends StatelessWidget {
  TextEditingController searchController = TextEditingController();
  var feeds =[
  {'img':'assets/images/4.jpg'
  },  
  {'img':'assets/images/5.jpg'
  }, 
  {'img':'assets/images/6.jpg'
  }, 
  {'img':'assets/images/1.jpg'
  },  
  {'img':'assets/images/2.jpg'
  }, 
  {'img':'assets/images/3.jpg'
  }, {'img':'assets/images/4.jpg'
  },  
  {'img':'assets/images/5.jpg'
  }, 
  {'img':'assets/images/6.jpg'
  }, 
  {'img':'assets/images/1.jpg'
  },  
  {'img':'assets/images/2.jpg'
  }, 
  {'img':'assets/images/3.jpg'
  }, {'img':'assets/images/4.jpg'
  },  
  {'img':'assets/images/5.jpg'
  }, 
  {'img':'assets/images/6.jpg'
  }, 
  {'img':'assets/images/1.jpg'
  },  
  {'img':'assets/images/2.jpg'
  }, 
  {'img':'assets/images/3.jpg'
  }, 

  ];
    
    

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 50),
          Row(
            children: [
              SizedBox(width: 10),
              Container(
                height: 36,
                width: 300,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Color(0XFF262626),
                ),
                child: TextField(
                  controller: searchController,
                  decoration: InputDecoration(
                    hintText: 'Search',
                    hintStyle: TextStyle(
                      fontSize: 16,
                      color: Color(0XFF8E8E93),
                      fontWeight: FontWeight.normal,
                    ),
                    prefixIcon: Icon(Icons.search),
                    border: InputBorder.none,
                  ),
                ),
              ),
              SizedBox(width: 10),
              Uihelper.CustomImage(imgurl: 'Live.png'),
            ],
          ),
          SizedBox(height: 20),
          Row(
            // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              SizedBox(width: 20),
              Container(
                height: 32,
                width: 75,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white54),
                  borderRadius: BorderRadius.circular(3),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Uihelper.CustomImage(imgurl: 'Icon (1).png'),
                    SizedBox(width: 5),
                    Text(
                      'IGTV',
                      style: TextStyle(fontSize: 14, color: Color(0XFFF9F9F9)),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 5),
              Container(
                height: 32,
                width: 75,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white54),
                  borderRadius: BorderRadius.circular(3),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.shopping_bag, color: Colors.white, size: 15),
                    SizedBox(width: 5),
                    Text(
                      'Shop',
                      style: TextStyle(fontSize: 14, color: Color(0XFFF9F9F9)),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 5),
              Container(
                height: 32,
                width: 50,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white54),
                  borderRadius: BorderRadius.circular(3),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(width: 5),
                    Text(
                      'Style',
                      style: TextStyle(fontSize: 14, color: Color(0XFFF9F9F9)),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 5),
              Container(
                height: 32,
                width: 60,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white54),
                  borderRadius: BorderRadius.circular(3),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(width: 5),
                    Text(
                      'Sports',
                      style: TextStyle(fontSize: 14, color: Color(0XFFF9F9F9)),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 5),
              Container(
                height: 32,
                width: 50,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white54),
                  borderRadius: BorderRadius.circular(3),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(width: 5),
                    Text(
                      'Auto',
                      style: TextStyle(fontSize: 14, color: Color(0XFFF9F9F9)),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Expanded(
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
              ),
              itemBuilder: (context, index) {
                return Container(
                  height: 124,
                  width: 124,
                  decoration: BoxDecoration(),
                  child: Image.asset(
                    feeds[index]['img']!,
                    fit: BoxFit.cover,
                  ),
                );
              },
              itemCount: feeds.length,
            ),
          ),
        ],
      ),
    );
  }
}
