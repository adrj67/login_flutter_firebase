import 'package:authentication/screens/login.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class UserScreen extends StatefulWidget{

  final User user;

  const UserScreen({required this.user});

  @override
  _UserScreenState createState () => _UserScreenState();
}

class _UserScreenState extends State<UserScreen>{

  late User _user;

  bool _isSendingVerification = false;
  bool _isSigningOut = false;

  @override
  void initState() {
    _user = widget.user;
    super.initState();
  }

  @override
  Widget build (BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text('User Page'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Name: ${_user.displayName}', 
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            Text(
              'Email: ${_user.email}', 
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            _user.emailVerified
               ? Text('Email Verificado',
               style: TextStyle(color: Colors.green),
               )
               : Text('Email NO Verificado',
                  style: TextStyle(color: Colors.red),
               ),
            _user.emailVerified
                ? Container()
                : _isSendingVerification
                    ?  const Center(child: CircularProgressIndicator())
                    :  Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ElevatedButton(
                            onPressed: () async {

                              setState(() {
                                _isSendingVerification = true;
                              });

                              await _user.sendEmailVerification();

                              setState(() {
                                _isSendingVerification = false;
                              });

                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green, // Color de fondo
                              //foregroundColor: Colors.white, // Color del texto/iconos
                              elevation: 5, // Sombra del botón
                            ), 
                            child: Text('Verificar Email', 
                                style: TextStyle(color: Colors.white),
                            )
                          ),
                        ],
                      ),
            _isSigningOut
              ?  const Center(child: CircularProgressIndicator())
              : ElevatedButton(
                onPressed: () async {

                  setState(() {
                    _isSigningOut = true;
                  });

                  FirebaseAuth.instance.signOut();

                  setState(() {
                    _isSigningOut = false;
                  });

                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (context) => LoginScreen())
                  );

                }, 
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrangeAccent, // Color de fondo
                  //foregroundColor: Colors.white, // Color del texto/iconos
                  elevation: 5, // Sombra del botón
                ),
                child: Text('Cerrar sesion', 
                    style: TextStyle( color: Colors.white),
                    )
                )    
          ],
        ),
      ),
    );
  }
}
