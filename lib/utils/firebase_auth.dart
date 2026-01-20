import 'package:firebase_auth/firebase_auth.dart';
import 'package:logging/logging.dart';

class FireAuth {

  
  static Future<User?> signInUsingEmailAndPass({
    required String email,
    required String password
  }) async {
    FirebaseAuth auth = FirebaseAuth.instance;
    User? user;

    final _log = Logger('FireAuth');


    try{
      UserCredential userCredential = await auth.signInWithEmailAndPassword(
        email: email, 
        password: password
      );
      user = userCredential.user;
    } on FirebaseAuthException catch (e){
      if (e.code == 'user-not-found'){
        _log.info('No user whith this email'); //antes print
      } else if (e.code == 'wrong-password'){
        _log.warning('Wrong Password'); //antes print
      }
    }
    return user;
  }

  static Future<User?> signUpUsingEmailAndPass({
    required String name,
    required String email,
    required String password
  }) async {

    FirebaseAuth auth = FirebaseAuth.instance;
    User? user;

    final _log = Logger('FireAuth');

    try{
      UserCredential userCredential = await auth.createUserWithEmailAndPassword(
        email: email, 
        password: password
      );

      user = userCredential.user; // machea el usuario vacio con los datos de email y password

      await user!.updateDisplayName(name); //agregamos el nombre
      await user.reload(); // recargamos el usuario con todos los datos completos
      user = auth.currentUser;

    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password'){
        _log.severe('Warning: weak password - Peligro: contraseña debil'); //antes print
      } else if (e.code == 'email-already-in-use'){
        _log.info('Error: Email already in use - Error: Email ya esta en uso'); //antes print
      }
    } catch (e) {
      _log.warning(e.toString());  //antes print
    }

    return user;

  }

}