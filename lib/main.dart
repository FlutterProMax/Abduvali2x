import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Settings(),
  ));
}


class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {

  List<Map<String, dynamic>> settings_items = [
    {
      "icon" : CupertinoIcons.profile_circled,
      "big_text" : "Account",
      "small_text" : "Number, Username, Bio",
      "color" : Colors.blue
    },
    {
      "icon" : CupertinoIcons.chat_bubble_text_fill,
      "big_text" : "Chat Settings",
      "small_text" : "Wallpaper, Night Mode, Animations",
      "color" : Colors.orangeAccent
    },
    {
      "icon" : Icons.key,
      "big_text" : "Privacy & Security",
      "small_text" : "Last Seen, Devices, Passkeys",
      "color" : Colors.green.shade500
    },
    {
      "icon" : Icons.volume_up_sharp,
      "big_text" : "Notifications",
      "small_text" : "Sounds, Calls, Badges",
      "color" : Colors.redAccent
    },
    {
      "icon" : CupertinoIcons.chart_pie,
      "big_text" : "Data and Storage",
      "small_text" : "Media Download settings",
      "color" : Colors.indigo
    },
    {
      "icon" : CupertinoIcons.folder_fill,
      "big_text" : "Chat Folders",
      "small_text" : "Sort chats info folders",
      "color" : Colors.blue
    },
    {
      "icon" : Icons.laptop_sharp,
      "big_text" : "Devices",
      "small_text" : "Manage connected devices",
      "color" : Colors.cyan
    },
    {
      "icon" : CupertinoIcons.battery_25,
      "big_text" : "Power Saving",
      "small_text" : "Reduce power usage on low charge",
      "color" : Colors.orange
    },
    {
      "icon" : CupertinoIcons.globe,
      "big_text" : "Langauge",
      "small_text" : "English",
      "color" : Colors.deepPurpleAccent.shade200
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: Colors.black,

        actions: [
          Icon(
            CupertinoIcons.search
          ),
          SizedBox(width: 27,),
          Icon(
            Icons.more_vert
          ),
          SizedBox(width: 10,)
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Center(
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: AssetImage(
                        "assets/carreras.jpg"
                    ),
                  ),

                  Positioned(
                    right: -3,
                    bottom: -5,
                    child: GestureDetector(
                      onTap: (){
                        showModalBottomSheet(
                          context: context,
                          builder: (context){
                            return Container(
                              height: 200,
                              child: Row(

                              ),
                            );
                          }
                        );
                      },
                      child: Container(
                        padding: EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          border: BoxBorder.all(
                            color: Colors.black,
                            width: 3
                          ),
                          borderRadius: BorderRadius.circular(50),
                          color: Colors.indigoAccent
                        ),
                        child: Icon(
                          Icons.camera_alt,
                          color: Colors.white,
                        ),
                      ),
                    )
                  )
                ],
              ),
            ),

            SizedBox(height: 20),
        
            Center(
              child: Text(
                "Álvaro Fernández Carreras",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold
                ),
              ),
            ),

            SizedBox(height: 20),
        
            Container(
              height: 600,
              padding: EdgeInsets.symmetric(
                horizontal: 7,
                vertical: 5
              ),
              margin: EdgeInsets.symmetric(
                horizontal: 10
              ),
              decoration: BoxDecoration(
                color: Colors.grey.shade900,
                borderRadius: BorderRadius.circular(15)
              ),
              child: ListView.builder(
                itemCount: settings_items.length,
                itemBuilder: (context, index){
                  final item = settings_items[index];

                  return ListTile(
                    leading: Container(
                      padding: EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: item["color"],
                        borderRadius: BorderRadius.circular(15)
                      ),
                      child: Icon(
                        item["icon"],
                        color: Colors.white,
                      ),
                    ),
                    title: Text(
                      item["big_text"],
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold
                      ),
                    ),
                    subtitle: Text(
                      item["small_text"],
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.grey.shade600
                      ),
                    ),
                  );
                }
              )
            ),

            SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}
