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
  
  //Constructor para Auto eléctrico
  Auto.electrico({
    required String marca,
    required String modelo,
    required int year,
  }) : combustible = "Eléctrico", super(marca: marca, modelo: modelo, year: year);
  

  // Sobrescribir método para mostrar también el tipo de combustible
  @override
  void infoVehiculo() {
    print('Auto: $marca $modelo ($year), Combustible: $combustible');
  }
}

// Ejemplo en main
void main() {
  // Auto normal
  final autoGasolina = Auto(marca: 'Honda', modelo: 'Civic', year: 2022, combustible: 'Gasolina');
  autoGasolina.infoVehiculo();

  // Auto eléctrico usando el constructor con nombre
  final autoElectrico = Auto.electrico(marca: 'Tesla', modelo: 'Model 3', year: 2023);
  autoElectrico.infoVehiculo();
}
