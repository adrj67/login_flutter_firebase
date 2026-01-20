import 'package:authentication/screens/register.dart';
import 'package:authentication/screens/userscreen.dart';
import 'package:authentication/utils/firebase_auth.dart';
import 'package:authentication/utils/validator.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

class LoginScreen extends StatefulWidget{

  @override
  _LoginScreenState createState () => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final _formKey = GlobalKey<FormState>();

  final _emailFieldController = TextEditingController();
  final _passwordFieldController = TextEditingController();

  final _focusEmail = FocusNode();
  final _focusPassword = FocusNode();

  bool _processing = false;

  // destruye los controllers por temas de limpieza y memoria
  @override
  void dispose(){
    _emailFieldController.dispose();
    _passwordFieldController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context){

    return GestureDetector(
      onTap: () {
        _focusEmail.unfocus();
        _focusPassword.unfocus();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text('Login Screen'),
        ),
        body: FutureBuilder(
          future: _initFirebase(), 
          builder: (context, snapshot){
            if (snapshot.connectionState == ConnectionState.done){
              return Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        'Login', 
                        style: TextStyle(
                          fontSize: 35,
                          fontWeight: FontWeight.bold,
                          color: Colors.lightBlue
                        ),
                      ),
                    ),
                    // Formulario
                    Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          TextFormField(
                            controller: _emailFieldController, 
                            focusNode: _focusEmail,
                            validator: (value) => Validator.validateEmail(email: value!),
                            decoration: InputDecoration(
                              hintText: 'Email'
                            ),
                          ),
                          SizedBox(height: 8,),
                          TextFormField(
                            controller: _passwordFieldController,
                            focusNode: _focusPassword,
                            validator: (value) => Validator.validatePassword(password: value!),
                            obscureText: true,
                            decoration: InputDecoration(
                              hintText: 'Password'
                            ),
                          ),
                        ],
                      ),
                    ),
              
                    SizedBox(),
                    _processing ? const Center(child: CircularProgressIndicator()) : 
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () async {
                              //sacamos el foco de los input
                              _focusPassword.unfocus();
                              _focusEmail.unfocus();
                              // Verifico que los validator no tengan advertencias
                              if (_formKey.currentState!.validate()){
                                 //cambiamos _processing de false a true
                                setState(() {
                                  _processing = true;
                                });
                                //Mandamos email y password a firebase_auth.dart (class FireAuth)
                                User? user = await FireAuth.signInUsingEmailAndPass(
                                  email: _emailFieldController.text,
                                  password: _passwordFieldController.text
                                );
                                //cambiamos _processing de true a false
                                setState(() {
                                  _processing = false;
                                });
                                            
                                if(user != null){
                                  //Cambiamos a la pantalla de usuario (userscreen)
                                  Navigator.of(context).pushReplacement(
                                    MaterialPageRoute(
                                      builder: (context) => UserScreen(user: user,)
                                    )
                                  );
                                }
                              }                             
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue, // color del botón
                              foregroundColor: Colors.white, // color del texto e íconos
                            ), 
                            child: Text('Login')
                          ),
                        ),

                        SizedBox(width: 25,),

                        Expanded(
                          child: ElevatedButton(
                            onPressed: (){
                              Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => RegisterScreen()
                                  )
                                );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green, // color del botón
                              foregroundColor: Colors.white, // color del texto e íconos
                            ), 
                            child: Text('Register')
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              );
            } 
            return const Center(
              child: CircularProgressIndicator(),
            );
          },
        ),
      ),
    );
  }

  Future<FirebaseApp> _initFirebase () async {

    FirebaseApp firebaseApp = await Firebase.initializeApp();
    return firebaseApp;
  }
}