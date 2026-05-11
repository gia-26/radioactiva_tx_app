import 'package:flutter/material.dart';
import 'package:radioactiva_tx/helpers/constants.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({ Key? key }) : super(key: key);

  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  bool light = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: appYellow),
          onPressed: () => Navigator.of(context).pop(),
         ),
        actions: <Widget>[
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              "Por estación",
              style: TextStyle(
                color: Theme.of(context).textTheme.bodyMedium?.color,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              )
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Switch(
              activeThumbColor: appYellow,
              value: light, 
              onChanged: (bool value) {
                setState(() {
                  light = value;
                });
              }
            ),
          )
        ],
      ),
      body: const Center(
        child: Text("Pantalla de Onboarding"),
      ),
    );
  }
}