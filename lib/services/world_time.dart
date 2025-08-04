import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:intl/intl.dart';
 class WorldTime {

   String location;
   late String time;
   String flag;
   String url;
   late bool isDayTime;
   WorldTime  ({required this.location, required this.url, required this.flag});

   Future<void> getTime() async {
     var apiUrl = Uri.parse(
         'https://timeapi.io/api/time/current/zone?timeZone=$url');
     http.Response response = await http.get(apiUrl);
     Map data = jsonDecode(response.body);
     // print(data);
     // print(data['date']);
     // print(data['time']);
     String datetime = data['dateTime'];
     DateTime now = DateTime.parse(datetime);
     isDayTime = now.hour > 6 && now.hour < 20 ? true : false;

     time = DateFormat.jm().format(now);
   }
 }
