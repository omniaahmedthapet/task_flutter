//!الطريقه الاولى if / if else

import 'dart:math';

void main() {
  int degree = Random().nextInt(101);

  print("Degree: $degree");

  String grade;

  if (degree >= 95) {
    grade = "+A";
  } else if (degree >= 90) {
    grade = "-A";
  } else if (degree >= 85) {
    grade = "+B";
  } else if (degree >= 80) {
    grade = "-B";
  } else if (degree >= 75) {
    grade = "+C";
  } else if (degree >= 70) {
    grade = "-C";
  } else if (degree >= 65) {
    grade = "+D";
  } else if (degree >= 60) {
    grade = "-D";
  } else {
    grade = "F";
  }

  print("Grade: $grade");
}

//!الطريقه الثانيه switch case

// import 'dart:math';

// void main() {
//   int degree = Random().nextInt(101);

//   print("Degree: $degree");

//   String grade;

//   switch (degree ~/ 5) {
//     case 20:
//     case 19:
//       grade = "+A";
//       break;
//     case 18:
//       grade = "-A";
//       break;
//     case 17:
//       grade = "+B";
//       break;
//     case 16:
//       grade = "-B";
//       break;
//     case 15:
//       grade = "+C";
//       break;
//     case 14:
//       grade = "-C";
//       break;
//     case 13:
//       grade = "+D";
//       break;
//     case 12:
//       grade = "-D";
//       break;
//     default:
//       grade = "F";
//   }

//   print("Grade: $grade");
// }
