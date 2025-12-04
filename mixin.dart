void main(List<String> args) {
  Person person =Person('hassanraza2486@gmail.com', '');
  person.diplayInfo();
  
}

class Person with logger , Validation{
  String mail;
  String password;

  Person(this.mail, this.password);


void diplayInfo(){

  if(validatePassword(password).isNotEmpty){
    log(validatePassword(password).toString());
    return;
  }


  log('User email is : $mail and password is : $password');
 
}

}
mixin logger {
  void log(String message){
    print(message);
  }
}

mixin Validation{
  String validatePassword(String value){
    if (value.isEmpty){
      return('Password is not empty');
    }
    return ''; 


}


}