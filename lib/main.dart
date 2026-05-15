
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:notes/screens/login.dart';
import 'package:notes/screens/landing.dart';

import 'firebase_options.dart';

Future<void> main () async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(notes());
}

class notes extends StatelessWidget{

  @override
  Widget build(BuildContext context) {
   return MaterialApp(
     initialRoute: "/",
     routes: {
       "/":(context)=>landing(),
       "/auth":(context)=>login(),
     },
   );
  }
}