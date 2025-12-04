void main(List<String> args) {
  Dog dog = Dog();
  Cat cat = Cat();

  dog.sound();
 
  cat.sound();
 
}

abstract class Animal {
  void sound();

  void eat() {
    print("Animal is eating");
  }
}

class Dog extends Animal {
  @override
  void sound() {
    super.eat();
    print("Dog barks");
  }
}

class Cat extends Animal {
  @override
  void sound() {
    super.eat();
    print("Cat meows");
  }
}
