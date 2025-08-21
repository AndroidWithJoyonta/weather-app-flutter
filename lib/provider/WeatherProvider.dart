import 'package:flutter/material.dart';
import 'package:weather/model/WeatherModel.dart';
import 'package:weather/service/WeatherService.dart';

class WeatherProvider extends ChangeNotifier{

  WeatherModel? _weatherModel;
  bool _isLoading = false;

  WeatherModel? get weatherModel => _weatherModel;
  bool get isLoading => _isLoading;


  void fetchWeather(String city) async {


    _isLoading = true;
    notifyListeners();

    try{
      _weatherModel = await WeatherService.getData(city);
      _isLoading = false;
      notifyListeners();

    }catch(e){

      _isLoading = false;
      notifyListeners();

    }


  }

}