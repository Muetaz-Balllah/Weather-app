// weather animations
String getWeatherAnimation(String? mainCondition) {
  if (mainCondition == null) return 'assets/sunny.json'; // الافتراضي إلى مشمس

  switch (mainCondition.toLowerCase()) {
    // ☀️ الطقس الصافي والمشمس
    case 'sunny':
      return 'assets/sunny.json';

    case 'clear':
      return 'assets/clear.json';

    // ☁️ الطقس الغائم والمغبر
    case 'partly cloudy':
    case 'cloudy':
    case 'overcast':
    case 'mist':
    case 'haze':
    case 'fog':
    case 'freezing fog':
      return 'assets/cloud.json';

    // 🌬️ الطقس العاصف والثلجي
    case 'blowing snow':
    case 'blizzard':
      return 'assets/windy.json';

    // 🌧️ الطقس الماطر والخفيف إلى المعتدل
    case 'patchy rain possible':
    case 'patchy light drizzle':
    case 'light drizzle':
    case 'freezing drizzle':
    case 'heavy freezing drizzle':
    case 'patchy light rain':
    case 'light rain':
    case 'moderate rain at times':
    case 'moderate rain':
    case 'heavy rain at times':
    case 'heavy rain':
      return 'assets/rain.json';

    // ⛈️ الطقس العاصف والرعدي
    case 'thundery outbreaks possible':
    case 'thunderstorm':
    case 'patchy light rain with thunder':
    case 'moderate or heavy rain with thunder':
    case 'patchy light snow with thunder':
    case 'moderate or heavy snow with thunder':
      return 'assets/thunder.json';

    // ❄️ الطقس الثلجي والخفيف إلى الثقيل
    case 'patchy snow possible':
    case 'patchy sleet possible':
    case 'patchy freezing drizzle possible':
    case 'light freezing rain':
    case 'moderate or heavy freezing rain':
    case 'light sleet':
    case 'moderate or heavy sleet':
    case 'patchy light snow':
    case 'light snow':
    case 'patchy moderate snow':
    case 'moderate snow':
    case 'patchy heavy snow':
    case 'heavy snow':
      return 'assets/snow.json';

    // 🌨️ الثلوج والأمطار المتجمدة
    case 'ice pellets':
    case 'light showers of ice pellets':
    case 'moderate or heavy showers of ice pellets':
      return 'assets/ice.json';

    // 🌦️ الزخات الماطرة والثلجية
    case 'light rain shower':
    case 'moderate or heavy rain shower':
    case 'torrential rain shower':
    case 'light sleet showers':
    case 'moderate or heavy sleet showers':
    case 'light snow showers':
    case 'moderate or heavy snow showers':
      return 'assets/showers.json';

    default:
      return 'assets/sunny.json'; // الافتراضي إلى مشمس
  }
}
