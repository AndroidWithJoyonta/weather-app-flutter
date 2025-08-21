class WeatherModel {

  final String name;
  final String description;
  final double temp;

  WeatherModel(
      {required this.name, required this.description, required this.temp});


  factory WeatherModel.fromJson(Map<String, dynamic> json){
    return WeatherModel(
        name: json['name'],
        description: json['weather'][0]['description'],
        temp: (json['main']['temp'] - 273.15).toDouble()
    );
  }


}