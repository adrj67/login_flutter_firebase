class Validator {

  static String? validateName ({required String name}) {
    if (name == null){
      return null;
    } 
    if (name.isEmpty){
      return 'El campo nombre no puede estar vacio - Name can\'t be empty';
    }
    return null;
  }

  static String? validateEmail ({required String email}) {
    if (email == null){
      return null;
    } 
    
    RegExp emailRegExp = RegExp(
      r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$"
    );
    
    if (email.isEmpty){
      return 'El campo Email no puede estar vacio';
    } else if (!emailRegExp.hasMatch(email)){
      return 'Ingrese un Email valido';
    }
    return null;
  }

  static String? validatePassword ({required String password}) {
    if (password == null){
      return null;
    } 
    if (password.isEmpty){
      return 'Password can\'t be empty - El campo password no puede estar vacio';
    } else if (password.length < 6){
      return 'El Password debe tener como minimo 6 caracteres';
    }
    return null;
  }

}