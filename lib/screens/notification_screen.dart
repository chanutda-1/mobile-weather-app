import 'package:flutter/material.dart';
//import '../constant/app_constant.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<Map<String, dynamic>> notifications = [
    {
      'type': 'weather_alert',
      'title': 'High UV Index Alert',
      'message': 'UV index is 8 (High). Consider wearing sunscreen.',
      'time': '2 hours ago',
      'icon': Icons.wb_sunny,
      'color': Colors.orange,
      'location': 'Bangkok',
    },
    {
      'type': 'weather_update',
      'title': 'Temperature Rising',
      'message': 'Current temperature: 32°C, feels like 36°C',
      'time': '4 hours ago',
      'icon': Icons.thermostat,
      'color': Colors.red,
      'location': 'Bangkok',
    },
    {
      'type': 'weather_warning',
      'title': 'High Humidity',
      'message': 'Humidity level at 68%. Stay hydrated!',
      'time': '6 hours ago',
      'icon': Icons.water_drop,
      'color': Colors.blue,
      'location': 'Bangkok',
    },
    {
      'type': 'daily_summary',
      'title': 'Daily Weather Summary',
      'message': 'Sunny day with max 32°C, min 24°C',
      'time': '1 day ago',
      'icon': Icons.summarize,
      'color': Colors.green,
      'location': 'Bangkok',
    },
  ];

  final List<Map<String, dynamic>> dailyRecords = [
    {
      'date': 'Today',
      'high': '32°C',
      'low': '24°C',
      'condition': 'Sunny',
      'humidity': '68%',
      'wind': '12 km/h',
      'uv': '8',
    },
    {
      'date': 'Yesterday',
      'high': '31°C',
      'low': '23°C',
      'condition': 'Partly Cloudy',
      'humidity': '72%',
      'wind': '8 km/h',
      'uv': '6',
    },
    {
      'date': '2 days ago',
      'high': '30°C',
      'low': '25°C',
      'condition': 'Cloudy',
      'humidity': '78%',
      'wind': '15 km/h',
      'uv': '4',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: DefaultTabController(
        length: 2,
        child: Column(
          children: [
            // Header
            Padding(
              padding: EdgeInsets.all(20),
              child: Row(
                children: [
                  Text(
                    'Weather Alerts',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[800],
                    ),
                  ),
                ],
              ),
            ),

            // Tab Bar
            Container(
              margin: EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 5,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: TabBar(
                indicator: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.elliptical(1500, 75)),
                  color: Colors.blue[600],
                ),
                labelColor: Colors.white,
                unselectedLabelColor: Colors.grey[600],
                tabs: [
                  Tab(text: '   Alerts   '),
                  Tab(text: '    Daily Records    '),
                ],
              ),
            ),

            SizedBox(height: 20),

            // Tab Views
            Expanded(
              child: TabBarView(
                children: [
                  // Alerts Tab
                  ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: 25),
                    itemCount: notifications.length,
                    itemBuilder: (context, index) {
                      return _buildNotificationItem(notifications[index]);
                    },
                  ),

                  // Daily Records Tab
                  ListView.builder(
                    padding: EdgeInsets.symmetric(horizontal: 25),
                    itemCount: dailyRecords.length,
                    itemBuilder: (context, index) {
                      return _buildDailyRecordItem(dailyRecords[index]);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationItem(Map<String, dynamic> notification) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: notification['color'].withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              notification['icon'],
              color: notification['color'],
              size: 20,
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  notification['title'],
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[800],
                    fontSize: 14,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  notification['message'],
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 12,
                  ),
                ),
                SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.location_on, size: 12, color: Colors.grey[400]),
                    SizedBox(width: 2),
                    Text(
                      notification['location'],
                      style: TextStyle(
                        color: Colors.grey[400],
                        fontSize: 10,
                      ),
                    ),
                    Spacer(),
                    Text(
                      notification['time'],
                      style: TextStyle(
                        color: Colors.grey[400],
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDailyRecordItem(Map<String, dynamic> record) {
    return Container(
      margin: EdgeInsets.only(bottom: 15),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                record['date'],
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
              ),
              Text(
                record['condition'],
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
          SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildRecordDetail('High', record['high'], Colors.red),
              _buildRecordDetail('Low', record['low'], Colors.blue),
              _buildRecordDetail('Humidity', record['humidity'], Colors.cyan),
            ],
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildRecordDetail('Wind', record['wind'], Colors.green),
              _buildRecordDetail('UV Index', record['uv'], Colors.orange),
              Container(width: 60), // Spacer
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRecordDetail(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            color: Colors.grey[500],
          ),
        ),
        SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }
}