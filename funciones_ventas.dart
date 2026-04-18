//OBLIGATORIO SEGUIR CON LA DOCUMENTACION
//Cosas por hacer: Terminar la conversion del archivo json del inventario. listo
//Como idea principal quiero hacer un inventario que se le puedan actualizar objetos con las descripciones y eso y el sistema lo cargue todo.
//IMPORTANTE seguir con normalidad con la transicion del codigo de python a dart.
//Falta: Crear la seleccion de objetos(listo), Crear el carrito de objetos(listo), Crear el sistema de facturas,Crear la base de datos de facturas *IDEA.
//Falta: Crear verificacion de usuario, junto almacenamiento de usuario.
//Idea futura: Hacer un inventario hipotetico que interactue en tiempo real.
//Conclusion: Crear la interfaz para dispositivos moviles, web y windows de manera sencila.
//Comprobar la integracion del mismo sistema para aplicaciones en multiples areas.
import 'dart:convert';
import 'package:http/http.dart' as http;
import "dart:io";

dynamic preguntarTexto(String texto) {
  stdout.write(texto);
  dynamic entrada = stdin.readLineSync() ?? "";
  return entrada;
}

//funcion para pedirle al usuario la tasa
double tasaManual() {
  stdout.write("Ingrese la tasa de cambio de hoy:\n");
  String? entrada = stdin.readLineSync();

  return double.parse(entrada!);
}

//Funcion para cargar la tasa de hoy
Future<double> tasaHoy() async {
  //intenta cargar la tasa bcv
  try {
    //Se carga la direccion de la api
    Uri url = Uri.parse("https://ve.dolarapi.com/v1/dolares/oficial");
    //espera a que la api responda
    http.Response response = await http.get(url);
    //Si la api responde (por lo general es 200) entonces:
    if (response.statusCode == 200) {
      //Diccionario con los datos de la api
      Map<String, dynamic> datos = json.decode(response.body);
      //Extrae la tasa
      double tasa = datos["promedio"];
      //por fin devuelve la tasa
      return tasa;
    }
    //si no responde pide la tasa manual
    else {
      print("La pagina no contesto, ingrese la tasa de manera manual:\n");
      double tasa = tasaManual();
      return tasa;
    }
  }
  //si no hay conexion pide la tasa manual
  catch (error) {
    print("No se pudo establecer conexion cambiando a manual...\n");
    double tasa = tasaManual();
    return (tasa);
  }
}

//Clase para definir la informacion del inventario
//La clase inventario se usa para extraer el inventario y volver objetos a cada uno.
//A futuro crear un inventario que se le agreguen cosas
class Inventario {
  String nombre;
  double usd;
  //La clase requiere si o si x.nombre y x.usd
  Inventario({required this.nombre, required this.usd});
  //La clase recibe de un diccionario llaves y las convierte es valores de la clase
  factory Inventario.fromJson(Map<String, dynamic> inventarioJson) {
    return Inventario(
      nombre: inventarioJson["nombre"],
      //Obliga a convertir el texto
      usd: (inventarioJson["usd"] as num).toDouble(),
    );
  }
}

//Funcion tocha para importar el inventario, Las variables estan raras XD.
Future importarInventario() async {
  File archivo = File("Basedelinventario.json");

  if (await archivo.exists()) {
    String contenidoCrudo = await archivo.readAsString();
    print("existe");

    List<dynamic> inventario = jsonDecode(contenidoCrudo);
    print(inventario);
    List<Inventario> inventarioTemporal = [];

    for (var mapa in inventario) {
      Inventario objeto = Inventario.fromJson(mapa);

      inventarioTemporal.add(objeto);

      return inventarioTemporal;
    }
  } else {
    List<Inventario> inventarioTemporal = [];
    return inventarioTemporal;
  }
}

List<String> agregarAlCarrito(
  List<Inventario> inventarioTotal,
  String seleccion,
  List<String> carrito,
) {
  for (var objeto in inventarioTotal) {
    if (seleccion.toLowerCase() == objeto.nombre.toLowerCase()) {
      print("Se ha añadido $seleccion a la lista");
      carrito.add(seleccion);
      return carrito;
    }
  }
  return [];
}

void main() async {
  List<String> carrito = [];
  double tasa = await tasaHoy();
  print("Tasa=$tasa");

  List<Inventario> inventarioTotal = await importarInventario();
  print(inventarioTotal);
  String seleccion = preguntarTexto("Ingrese lo que desea comprar");
  agregarAlCarrito(inventarioTotal, seleccion, carrito);
  print(carrito);
}
