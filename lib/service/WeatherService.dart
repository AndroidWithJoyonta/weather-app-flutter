 import 'dart:convert';

import 'package:weather/model/WeatherModel.dart';
import 'package:http/http.dart' as http;

class WeatherService{


 static Future<WeatherModel?> getData(String country) async{

    final api = '4fdc4d402f288a30dfa46745f7b02d41';
    
    final uri = Uri.parse("https://api.openweathermap.org/data/2.5/weather?q=$country&appid=$api");

    try{

      final respone = await http.get(uri);

      if(respone.statusCode == 200){
        //print(jsonDecode(respone.body));
        return WeatherModel.fromJson(jsonDecode(respone.body));
      }

    }catch(e){
      //print(e.toString());

    }

  }


 }