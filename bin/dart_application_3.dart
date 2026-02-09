import 'dart:io';
import 'dart:math';

void main() {
  print("введите число 1");
  double f = double.parse(stdin.readLineSync()!);
  
  print("введите оператор (+, -, *, /, ^, ~/ , %, ==, !=, >, <, >=, <=, &&, ||, !)");
  String op = stdin.readLineSync()!;
  
  print("введите число 2");
  double s = double.parse(stdin.readLineSync()!);
  
  switch(op) {
    case '+':
      print("результат: ${f + s}");
      break;
    case '-':
      print("результат: ${f - s}");
      break;
    case '*':
      print("результат: ${f * s}");
      break;
    case '/':
      if (s == 0) {
        print("ошибка: деление на ноль");
      } else {
        print("результат: ${f / s}");
      }
      break;
    case '^':
      print("результат: ${pow(f, s)}");
      break;
    case '~/':
      print("результат: ${f ~/ s}");
      break;
    case '%':
      print("результат: ${f % s}");
      break;
    case '==':
      print("результат: ${f == s}");
      break;
    case '!=':
      print("результат: ${f != s}");
      break;
    case '>':
      print("результат: ${f > s}");
      break;
    case '<':
      print("результат: ${f < s}");
      break;
    case '>=':
      print("результат: ${f >= s}");
      break;
    case '<=':
      print("результат: ${f <= s}");
      break;
    case '&&':
      print("результат: ${(f != 0) && (s != 0)}");
      break;
    case '||':
      print("результат: ${(f != 0) || (s != 0)}");
      break;
    case '!':
      print("результат: ${!(f == s)}");
      break;
    default:
      print("ошибка: неизвестный оператор");
      return;
  }
}