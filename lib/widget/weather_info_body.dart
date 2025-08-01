import 'package:flutter/material.dart';
import 'package:weather_app/model/weather_model.dart';

class WeatherInfoBody extends StatelessWidget {
  const WeatherInfoBody({super.key, required this.weatherModel});
  final WeatherModel weatherModel;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            getThemColor(weatherModel.weatherCondition),
            getThemColor(weatherModel.weatherCondition)[300] ??
                Colors.transparent,
            getThemColor(weatherModel.weatherCondition)[50] ??
                Colors.transparent,
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              weatherModel.cityName,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 32,
              ),
            ),
            Text(
              'Updated at ${weatherModel.date.hour}:${weatherModel.date.minute}',
              style: const TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.network(weatherModel.image ??
                    'رابط صورة افتراضي'), // إضافة رابط افتراضي
                Text(
                  weatherModel.weatherCondition,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 32),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('Max Temp: ${weatherModel.maxTemp}',
                        style: const TextStyle(fontSize: 16)),
                    Text('Min Temp: ${weatherModel.minTemp}',
                        style: const TextStyle(fontSize: 16)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 32),
            Text(
              weatherModel.temp.toString(),
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 32),
            ),
          ],
        ),
      ),
    );
  }
}

MaterialColor getThemColor(String condition) {
  switch (condition) {
    case 'sunny':
      return Colors.orange;
    case 'rainy':
      return Colors.blue;
    case 'cloudy':
      return Colors.grey;
    case 'stormy':
      return Colors.purple;
    case 'snowy':
      return Colors.lime;
    default:
      return Colors.blueGrey;
  }
}
