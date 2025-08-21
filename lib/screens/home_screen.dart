import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather/provider/WeatherProvider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<WeatherProvider>(context);
    TextEditingController controller = TextEditingController();

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'Weather App',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          backgroundColor: Colors.black12,
        ),
        backgroundColor: Colors.black12,
        body: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextField(
                      controller: controller,
                      style: TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: 'Search city',
                        hintStyle: TextStyle(color: Colors.grey),
                        contentPadding: EdgeInsets.symmetric(horizontal: 20),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        suffixIcon: IconButton(
                          onPressed: () {
                            provider.fetchWeather(controller.text);
                          },
                          icon: Icon(Icons.search),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            provider.weatherModel == null
                ? CircularProgressIndicator()
                : Column(
              children: [
                Text(
                  provider.weatherModel!.name,
                  style: TextStyle(color: Colors.white, fontSize: 25),
                ),
                Text(
                  '${provider.weatherModel!.temp.round()}°C', // ১ সংখ্যা দেখাবে
                  style: TextStyle(color: Colors.white, fontSize: 40),
                ),
              ],
            ),

          ],
        ),
      ),
    );
  }
}
