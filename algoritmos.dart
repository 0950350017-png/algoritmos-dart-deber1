// Desarrollar algoritmos con lenguaje Dart - Deber 1
// Estudiante: Michael Joao Peralta Loy

void main() {
  print('=== ALGORITMOS BÁSICOS EN DART ===\n');

  // 1. Número par o impar
  int numero = 24;
  print('1. Par o Impar:');
  print('El número $numero es ${esPar(numero) ? "par" : "impar"}.\n');

  // 2. Promedio de calificaciones y aprobación
  List<double> notas = [8.5, 9.0, 7.5, 10.0];
  double promedio = calcularPromedio(notas);
  print('2. Promedio de Notas:');
  print('Notas: $notas');
  print('Promedio: ${promedio.toStringAsFixed(2)} - Estado: ${promedio >= 7.0 ? "Aprobado" : "Reprobado"}\n');

  // 3. Mayor y menor de una lista
  List<int> valores = [15, 42, 7, 89, 23, 3];
  print('3. Mayor y Menor:');
  print('Lista: $valores');
  print('Mayor: ${encontrarMayor(valores)} | Menor: ${encontrarMenor(valores)}\n');

  // 4. Factorial de un número
  int nFactorial = 5;
  print('4. Factorial:');
  print('El factorial de $nFactorial es ${calcularFactorial(nFactorial)}.\n');

  // 5. Serie de Fibonacci
  int terminos = 8;
  print('5. Serie de Fibonacci ($terminos términos):');
  print(generarFibonacci(terminos));
}

bool esPar(int n) => n % 2 == 0;

double calcularPromedio(List<double> lista) {
  double suma = 0;
  for (var nota in lista) {
    suma += nota;
  }
  return suma / lista.length;
}

int encontrarMayor(List<int> lista) {
  int mayor = lista[0];
  for (var n in lista) {
    if (n > mayor) mayor = n;
  }
  return mayor;
}

int encontrarMenor(List<int> lista) {
  int menor = lista[0];
  for (var n in lista) {
    if (n < menor) menor = n;
  }
  return menor;
}

int calcularFactorial(int n) {
  int resultado = 1;
  for (int i = 1; i <= n; i++) {
    resultado *= i;
  }
  return resultado;
}

List<int> generarFibonacci(int cantidad) {
  List<int> serie = [];
  int a = 0, b = 1;
  for (int i = 0; i < cantidad; i++) {
    serie.add(a);
    int siguiente = a + b;
    a = b;
    b = siguiente;
  }
  return serie;
}
