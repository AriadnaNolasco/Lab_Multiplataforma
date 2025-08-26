// Clase abstracta Empleado
abstract class Empleado {
  String nombre;
  double salario;

  Empleado({
    required this.nombre,
    required this.salario,
  });

  // Método abstracto que cada hijo debe implementar
  double calcularBonificacion();

  // Método concreto heredado por todos
  void mostrarInfo() {
    print('Empleado: $nombre, Salario: \$${salario.toStringAsFixed(2)}');
  }
}

// Subclase Gerente
class Gerente extends Empleado {
  Gerente({
    required String nombre,
    required double salario,
  }) : super(nombre: nombre, salario: salario);

  @override
  double calcularBonificacion() {
    // Ejemplo: 20% del salario
    return salario * 0.20;
  }

  @override
  void mostrarInfo() {
    print('Gerente: $nombre, Salario: \$${salario.toStringAsFixed(2)}, '
        'Bonificación: \$${calcularBonificacion().toStringAsFixed(2)}');
  }
}

// Subclase Operario
class Operario extends Empleado {
  Operario({
    required String nombre,
    required double salario,
  }) : super(nombre: nombre, salario: salario);

  @override
  double calcularBonificacion() {
    // Ejemplo: 10% del salario
    return salario * 0.10;
  }

  @override
  void mostrarInfo() {
    print('Operario: $nombre, Salario: \$${salario.toStringAsFixed(2)}, '
        'Bonificación: \$${calcularBonificacion().toStringAsFixed(2)}');
  }
}

// Ejemplo en main
void main() {
  final gerente = Gerente(nombre: 'Laura', salario: 5000);
  final operario = Operario(nombre: 'Carlos', salario: 2000);

  gerente.mostrarInfo();
  operario.mostrarInfo();
}
