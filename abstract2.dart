void main(List<String> args) {
   Car car = Car();
  Bike bike = Bike();

  car.start();
  car.stop();
  car.honk();

  bike.start();
  bike.stop();
  bike.honk();


}

abstract class vahichle{  
  void start();
  void stop();
  void honk();
}

class Car extends vahichle {
  @override
  void start() {
    print('Car started');
  }

  @override
  void stop() {
    print('Car stopped');
  }

  @override
  void honk() {
    print('Car honked');
  }
}

class Bike extends vahichle {
  @override
  void start() {
    print('Bike started');
  }

  @override
  void stop() {
    print('Bike stopped');
  }

  @override
  void honk() {
    print('Bike honked');
  }
}