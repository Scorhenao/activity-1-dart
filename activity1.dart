import 'dart:io';
import 'dart:math';
void main(){
  while (true) {
    menu();
  }
}

menu (){
  print("Seleccione una opción:");
  print("1. Opción 1");
  print("2. Opción 2");
  print("3. Opción 3");
  print("4. Opción 4");
  print("5. Opción 5");
  print("6. Opción 6");
  print("7. Salir");
  
  String? option = stdin.readLineSync();

  switch(option){
    case "1":
        print("Ingrese la velocidad (m/s):");
        double? v = double.tryParse(stdin.readLineSync() ?? "0");
        print("Ingrese el tiempo (s):");
        double? t = double.tryParse(stdin.readLineSync() ?? "0");


        if (v != null && t != null) {
          calculateDistance(v, t);
        } else {
          print("Entrada inválida. Por favor, ingrese números válidos.");
        }
        break;
    case "2":

        print("Ingrese las notas del estudiante: ");

        print("Nota 1: ");
        double? n1 = double.tryParse(stdin.readLineSync() ?? "0");
        print("Nota 2: ");
        double? n2 = double.tryParse(stdin.readLineSync() ?? "0");
        print("Nota 3: ");
        double? n3 = double.tryParse(stdin.readLineSync() ?? "0");

        if (n1 != null && n2 != null && n3 != null) {
          calculateAverage(n1, n2, n3);
        } else {
          print("Entrada inválida. Por favor, ingrese números válidos.");
        }
      break;
    case "3":
        print("Ingrese el numero de partidos ganados: ");
        int? w = int.tryParse(stdin.readLineSync() ?? "0");
        print("Ingrese el numero de partidos perdidos: ");
        int? l = int.tryParse(stdin.readLineSync() ?? "0");
        print("Ingrese el numero de partidos empatados: ");
        int? d = int.tryParse(stdin.readLineSync() ?? "0");

        if (w != null && l != null && d != null) {
          totalPoints(w, l, d);
        } else {
          print("Entrada inválida. Por favor, ingrese números válidos.");
        }
      break;
    case "4":
        print("Ingrese su nombre: ");
        String? name = stdin.readLineSync();
        print("Ingrese sus horas laboradas: ");
        double? hours = double.tryParse(stdin.readLineSync() ?? "0");
        print("Ingrese la tarifa por hora: ");
        double? rate = double.tryParse(stdin.readLineSync() ?? "0");

        if (name != null && hours != null && rate != null) {
          calculateSalary(name, hours, rate);
        } else {
          print("Entrada inválida. Por favor, ingrese números válidos.");
        }
      break;
    case "5":
        print("Ingrese el cateto a: ");
        double? a = double.tryParse(stdin.readLineSync() ?? "0");
        print("Ingrese el cateto b: ");
        double? b = double.tryParse(stdin.readLineSync() ?? "0");

        if (a != null && b != null) {
          hypotenuse(a, b);
        } else {
          print("Entrada inválida. Por favor, ingrese números válidos.");
        }
      break;
    case "6":
        print("Ingrese la temperatura en Celsius: ");
        double? celsius = double.tryParse(stdin.readLineSync() ?? "0");

        if (celsius != null) {
          celsiusToFahrenheit(celsius);
        } else {
          print("Entrada inválida. Por favor, ingrese un número válido.");
        }
      break; 
    case "7":
      print("Saliendo del programa...");
      exit(0);
    default:
      print("Opción no válida, por favor intente de nuevo.");
  }
}

calculateDistance(double v, double s){
  double distance = v * s;
  print("La distancia recorrida es: $distance m");
}

calculateAverage(double n1, double n2, double n3) {
  double average = (n1 + n2 + n3) / 3;
  print("El promedio es: $average");
}

totalPoints(int w, int l, int d){
  int total = (w * 3) + (l * 0) + (d * 1);
  print("El total de puntos es: $total");
}

calculateSalary(String name, double hours, double rate) {
  double salary = hours * rate;
  print("El salario de $name es: $salary");
}

hypotenuse(double a, double b) {
  return print("La hipotenusa es: ${sqrt(pow(a, 2) + pow(b, 2))}");
}


celsiusToFahrenheit(double celsius) {
  return print("La temperatura en Fahrenheit es: ${(celsius * 1.8) +32}");
}