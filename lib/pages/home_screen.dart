import 'package:flutter/material.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {
  Map data = {};

  @override
  Widget build(BuildContext context) {final routeData = ModalRoute.of(context)?.settings.arguments;
  if (data.isEmpty && routeData != null && routeData is Map) {
    data = Map<String, dynamic>.from(routeData);
  }

  String bgImage = (data['isDayTime'] ?? true) ? 'assets/img/day.jpg' : 'assets/img/night.jpg';
    Color bgColor = (data['isDayTime'] ?? true) ? (Colors.blue[600] ?? Colors.blue) : (Colors.indigo[700] ?? Colors.indigo);

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
          child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(bgImage),
                  fit: BoxFit.cover,
                ),
              ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(0, 80, 0, 0),
              child: Column(
                children: [
                  TextButton.icon(
                    onPressed: () async {
                      dynamic result = await Navigator.pushNamed(context, '/location');
                      if (result != null && result is Map) {
                        setState(() {
                          data = {
                            'time': result['time'],
                            'location': result['location'],
                            'isDayTime': result['isDayTime'],
                            'flag': result['flag']
                          };
                        });
                      }
                    },
                    icon: Icon(
                      Icons.edit_location_alt,
                      color: (data['isDayTime'] ?? true) ? Colors.black : Colors.white,
                    ),
                    label: Text(
                      'Edit location',
                      style: TextStyle(
                        color: (data['isDayTime'] ?? true) ? Colors.black : Colors.white,
                      ),
                    ),
                  ),

                  SizedBox(height: 20.0),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        data['location'],
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28.0,
                          letterSpacing: 2.0,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Text(
                    data['time'] ?? '--:--',
                    style: TextStyle(
                      fontSize: 60.0,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontFamily: 'Courier', // Monospaced for digital effect
                      letterSpacing: 4.0,
                      shadows: [
                        Shadow(
                          blurRadius: 10.0,
                          color: (data['isDayTime'] ?? true) ? Colors.blueAccent : Colors.indigoAccent,
                          offset: Offset(0, 0),
                        ),
                      ],
                    ),
                  ),

                ],
              ),
            ),
          )
      ),
    );
  }
}
