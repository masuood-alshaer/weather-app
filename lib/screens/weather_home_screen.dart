import 'package:flutter/material.dart';

class WeatherHomeScreen extends StatelessWidget {
  const WeatherHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xffE8F5E9),
        appBar: AppBar(
          title: const Text('الطقس'),
          centerTitle: true,
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // المدينة
              const Text(
                'نابلس',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'اليوم',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 20),

              // درجة الحرارة
              const Text(
                '25°',
                style: TextStyle(
                  fontSize: 70,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'مشمس',
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 20),

              const Icon(
                Icons.wb_sunny,
                size: 80,
                color: Colors.orange,
              ),

              const SizedBox(height: 30),

              // كروت التفاصيل
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  WeatherCard(
                    title: 'الرطوبة',
                    value: '60%',
                    icon: Icons.water_drop,
                  ),
                  WeatherCard(
                    title: 'الرياح',
                    value: '12 كم/س',
                    icon: Icons.air,
                  ),
                  WeatherCard(
                    title: 'الضغط',
                    value: '1012',
                    icon: Icons.speed,
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // توقعات الأيام
              Expanded(
                child: ListView(
                  children: const [
                    ForecastItem(day: 'الأحد', temp: '24°'),
                    ForecastItem(day: 'الإثنين', temp: '26°'),
                    ForecastItem(day: 'الثلاثاء', temp: '23°'),
                    ForecastItem(day: 'الأربعاء', temp: '27°'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// كرت المعلومات
class WeatherCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const WeatherCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 5),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.green.shade100,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.green),
            const SizedBox(height: 8),
            Text(title),
            const SizedBox(height: 5),
            Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// عنصر التوقع
class ForecastItem extends StatelessWidget {
  final String day;
  final String temp;

  const ForecastItem({
    super.key,
    required this.day,
    required this.temp,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(day),
          Row(
            children: [
              const Icon(Icons.wb_sunny, color: Colors.orange),
              const SizedBox(width: 10),
              Text(temp),
            ],
          ),
        ],
      ),
    );
  }
}
