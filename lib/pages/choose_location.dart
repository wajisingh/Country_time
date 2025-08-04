import 'package:flutter/material.dart';
import 'package:world_time/services/world_time.dart';

class ChooseLocation extends StatefulWidget {
  const ChooseLocation({super.key});

  @override
  State<ChooseLocation> createState() => _ChooseLocationState();
}

class _ChooseLocationState extends State<ChooseLocation> {
  List<WorldTime> location=[
    WorldTime(location: "London", url: 'Europe/London', flag: 'assets/img/uk.png'),
    WorldTime(location: 'Karachi', url: 'Asia/Karachi', flag: 'assets/img/pak.jpg'),
    WorldTime(location: "Berlin", url: 'Europe/Berlin', flag: 'assets/img/ger.png'),
    WorldTime(location: "Jakarta", url: 'Asia/Jakarta', flag: 'assets/img/indo.png'),
    WorldTime(location: "Seoul", url: 'Asia/Seoul', flag: 'assets/img/korea.png'),
    WorldTime(location: "New York", url: 'America/New_York', flag:'assets/img/us.png'),
    WorldTime(location: "Rome", url:'Europe/Rome', flag: 'assets/img/fra.png'),
    WorldTime(location: "Moscow", url:'Europe/Moscow', flag: 'assets/img/rus.png')
  ];

  void updateTime(index) async{
    WorldTime instance=location[index];
    await instance.getTime();
    // Navigate to home screen
    Navigator.pop(context, {
      'location':instance.location,
      'flag':instance.flag,
      'time':instance.time,
      'isDayTime':instance.isDayTime,

    }
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Colors.grey[250],
      appBar: AppBar(
        iconTheme: IconThemeData(
        color: Colors.white),
        // or any color you want
        title: Text("Choose a location",style:
          TextStyle(
            fontSize: 16,
            color: Colors.white,
            fontWeight: FontWeight.bold
          )
        ),
        centerTitle: true,
        backgroundColor: Colors.blue[900],
      ),
        body: ListView.builder(
          itemCount: location.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0), // external margin
              child: Card(
                elevation: 4, // gives shadow
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  contentPadding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0), // internal padding
                  onTap: () {
                    updateTime(index);
                  },
                  title: Text(
                    location[index].location,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  leading: CircleAvatar(
                    radius: 25,
                    backgroundImage: AssetImage('${location[index].flag}'),
                  ),
                  trailing: Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey[600]),
                ),
              ),
            );
          },
        )

    );
  }
}
