// enum Status { pending, approved, rejected }

// void main() {
//   Status currentStatus = Status.pending;

//   switch (currentStatus) {
//     case Status.pending:
//       print("Your request is pending.");
//       break;

//     case Status.approved:
//       print("Your request is approved!");
//       break;

//     case Status.rejected:
//       print("Your request was rejected.");
//       break;
//   }
// }


// void main(List<String> args) {
//   Light light = Light(trafficLights.green);
//   light.display();
//   light.lights = trafficLights.yellow;
//   light.display();
//   light.lights = trafficLights.red;
//   light.display();

  
  
  
// }

// enum trafficLights { red , yellow , green
// }
// class Light {
//   trafficLights lights;
//   Light(this.lights);

//   void display(){
//     switch (lights) {
//       case trafficLights.red:
//         print("STOP");
//         break;
//       case trafficLights.yellow:
//         print("PREPARE TO Go");
//         break;
//       case trafficLights.green:
//         print("GO");
//         break;
//       default:
//         break;
//     }
//   }
//   }

enum UserRole {
  admin,
  teacher,
  student,
}

void main() {
  UserRole role = UserRole.student; 

  switch (role) {
    case UserRole.admin:
      print("You are Admin");
      break;

    case UserRole.teacher:
      print("You are Teacher");
      break;

    case UserRole.student:
      print("You are Student");
      break;
  }
}

