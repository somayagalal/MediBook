import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AppointmentsScreen extends StatefulWidget{
  const AppointmentsScreen({super.key});
  @override
  State<AppointmentsScreen> createState() {
    return _AppointmentsScreen();
  }
  
}

class _AppointmentsScreen extends State<AppointmentsScreen>{
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My appointments'),
      ),
    );
  }
  
  
}