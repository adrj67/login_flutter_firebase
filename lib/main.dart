import 'package:authentication/screens/login.dart';
import 'package:flutter/material.dart';
import 'package:logging/logging.dart';

/*
flutter run -t lib/main.dart

LISTA REPRODUCCION
https://www.youtube.com/playlist?list=PLkVpKYNT_U9frI8-qia9vN3k-V7huavBB

53) https://www.youtube.com/watch?v=1z9LpYFaRIg&list=PLkVpKYNT_U9frI8-qia9vN3k-V7huavBB&index=65 . 13.1 Intro - Backend Firebase
54) https://www.youtube.com/watch?v=T_N8Izxy8YA&list=PLkVpKYNT_U9frI8-qia9vN3k-V7huavBB&index=66 - Firestore
55) https://www.youtube.com/watch?v=qccubTrqs_c&list=PLkVpKYNT_U9frI8-qia9vN3k-V7huavBB&index=67 - Leyendo Firestore
56) https://www.youtube.com/watch?v=4hahRVrLvHs&list=PLkVpKYNT_U9frI8-qia9vN3k-V7huavBB&index=68 - Escribiendo en firestore + transactions
57) https://www.youtube.com/watch?v=G10Rei2wicI&list=PLkVpKYNT_U9frI8-qia9vN3k-V7huavBB&index=69 - Borrando en firestore

58) https://www.youtube.com/watch?v=lLFvSOIEBOs&list=PLkVpKYNT_U9frI8-qia9vN3k-V7huavBB&index=70 - Authentication 
59) https://www.youtube.com/watch?v=88CKCaSFBag&list=PLkVpKYNT_U9frI8-qia9vN3k-V7huavBB&index=71 - Login (Authentication parte 2)
60) https://www.youtube.com/watch?v=1wlwVntcjV8&list=PLkVpKYNT_U9frI8-qia9vN3k-V7huavBB&index=72 - User page (Authentication parte 3)
CORREO DE PRUEBA
cdprueba340@gmail.com
(aaaa1234)

61) https://www.youtube.com/watch?v=ut4Dn4741Lg&list=PLkVpKYNT_U9frI8-qia9vN3k-V7huavBB&index=73 - Registro  (Authentication parte 4)
62) https://www.youtube.com/watch?v=CMSjEyFFhC0&list=PLkVpKYNT_U9frI8-qia9vN3k-V7huavBB&index=74 - Sign out y verificar email
63) https://www.youtube.com/watch?v=tJptYOP1FVs&list=PLkVpKYNT_U9frI8-qia9vN3k-V7huavBB&index=75 -  Form y validator
64) https://www.youtube.com/watch?v=W_sC2le87LY&list=PLkVpKYNT_U9frI8-qia9vN3k-V7huavBB&index=76 - Preparando el proyecto
 minuto 3:07
*/

void main() {

  Logger.root.level = Level.ALL;

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Autenticacion',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: LoginScreen(),
    );
  }
}
