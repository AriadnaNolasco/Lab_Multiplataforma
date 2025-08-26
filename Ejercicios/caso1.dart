//clase base
class Vehiculo {
  String marca;
  String modelo;
  int year;

  //constructor
  Vehiculo({required this.marca, required this.modelo, required this.year});

  void infoVehiculo() {
    print('Vehículo: $marca $modelo ($year)');
  }
}

// Subclase Auto que hereda de Vehiculo
class Auto extends Vehiculo {
  String combustible;

  // Constructor que también inicializa la clase padre
  Auto({
    required String marca,
    required String modelo,
    required int year,
    required this.combustible,
  }) : super(marca: marca, modelo: modelo, year: year);

  // Sobrescribir método para mostrar también el tipo de combustible
  @override
  void infoVehiculo() {
    print('Auto: $marca $modelo ($year), Combustible: $combustible');
  }
}

// Ejemplo en main
void main() {
  final vehiculo = Vehiculo(marca: 'Toyota', modelo: 'Corolla', year: 2020);
  vehiculo.infoVehiculo();

  final auto = Auto(
    marca: 'Honda',
    modelo: 'Civic',
    year: 2022,
    combustible: 'Gasolina',
  );
  auto.infoVehiculo();
}
