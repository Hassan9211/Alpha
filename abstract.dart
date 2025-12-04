import 'dart:io';

void main(List<String> args) {
  ApiService apiService = ApiService();

  print("Enter your mail");
  String mail = stdin.readLineSync()!;
  print("Enter your password");
  String password = stdin.readLineSync()!;

  apiService.postServer({'mail': mail, 'password': password});
}

abstract class BaseApiService {
  void getServer();
  void postServer(var data);
}

class ApiService extends BaseApiService {
  @override
  void getServer() {}
  

  @override
  void postServer(var data) async {
    print('Api hit');
    await Future.delayed(Duration(seconds: 4));
    print('You successfully login ');
  }
}