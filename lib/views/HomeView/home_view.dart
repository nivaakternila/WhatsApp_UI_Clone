import 'package:cheatbox/MessageScreen/message_screen.dart';
import 'package:flutter/material.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  List<Map>  chatList =[
  {
    'name' :"Niva Akter Nila",
     'image':"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRudP1K7JlW05tDHt_glYfNLo0zsVvFoQHkCA&s",
     'last_msg': 'Hello, How are you?',
      'time' : '07.00PM',
      'count' : 0,
},
    {
      'name' :"Aminul Islam",
      'image':"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQksR3Lt2Iy2rlmUKvJmc27GcXpe297gINhTA&s",
      'last_msg': 'Hey,What are you doning now?',
      'time' : '06.00PM',
      'count' : 1,
    },

  ];
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      initialIndex: 1,
      child: Scaffold(

        appBar: AppBar(
          backgroundColor: Color(0xFF075E55),
          title: const Text("WhatsApp",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          actions: [
            IconButton(
              onPressed: () {},
              icon: Icon(
                Icons.search,
                color: Colors.white.withOpacity(.7),
              ),
            ),

            IconButton(onPressed:(){}, icon:  Icon(
              Icons.more_vert,
              color: Colors.white.withOpacity(.7),),)
          ],
          bottom: TabBar(

            unselectedLabelColor: Colors.white.withOpacity(.5),
            labelColor: Colors.white,
            tabs:const [
              Tab(

                icon: Icon(Icons.camera_alt_rounded),
              ),
              Tab(
                text: "CHATAS",
              ),
              Tab(
                text: "STATUS",
              ),
              Tab(
                text: "CALL",
              ),


            ],
            indicatorColor: Colors.white,
            indicatorSize: TabBarIndicatorSize.tab,
          ),
        ),
        body: TabBarView(children: [
          Text("1st tab"),
          ListView.builder(
            itemCount: chatList.length,

            itemBuilder: (context,index) {
              return ListTile(
                onTap: (){
                 Navigator.push(context,MaterialPageRoute(builder: (context)=>MessageScreen(
                   name: chatList[index]['name'],
                   image: chatList[index]['image'],
                 ),));
                },
                leading: CircleAvatar(
                  backgroundImage: NetworkImage(chatList[index]['image'] ),
                ),
                title: Text( chatList[index]['name'],
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(chatList[index]['last_msg'],
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      color: Colors.black.withOpacity(.5)
                  ),
                ),
                trailing: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(chatList[index]['time'],
                      style: TextStyle(
                      color:chatList[index]['count']==0? Colors.black: const Color(0xFF10CE62),
                      ),
                    ),
                    chatList[index]['count']==0?const SizedBox():Container(
                      height: 25,
                      width: 25,
                      decoration: BoxDecoration(
                        color: const Color(0xFF075E55),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(chatList[index]['count'].toString(),
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                            fontSize: 16,
                          ),),
                      ),

                    ),
                  ],
                ),
              );

            }, ),
          Text("3rd tab"),
          Text("4th tab"),

        ],

        ),
        floatingActionButton: FloatingActionButton(
          shape: const CircleBorder(),
          backgroundColor: Color(0xFF075E55),
          onPressed: (){},
          child: const Icon(Icons.message,color: Colors.white,),
        ),
      ),
    );
  }
}
