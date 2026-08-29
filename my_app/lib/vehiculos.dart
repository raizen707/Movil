class Vehiculos {
  String id;
  String nombre;
  String correo;
  String telefono;
  String marca;
  String modelo;
  String color;
  String transmision;
  int anio;
  bool gps;
  bool sunroof;
  bool camara;
  String comentario;
  DateTime fecha;

  Vehiculos({
    required this.id,
    required this.nombre,
    required this.correo,
    required this.telefono,
    required this.marca,
    required this.modelo,
    required this.color,
    required this.transmision,
    required this.anio,
    required this.gps,
    required this.sunroof,
    required this.camara,
    required this.comentario,
    required this.fecha,
  });

  factory Vehiculos.fromJson(Map<String, dynamic> json) {
    return Vehiculos(
      id: json['id'] as String,
      nombre: json['nombre'] as String,
      correo: json['correo'] as String,
      telefono: json['telefono'] as String,
      marca: json['marca'] as String,
      modelo: json['modelo'] as String,
      color: json['color'] as String,
      transmision: json['transmision'] as String,
      anio: json['anio'] as int,
      gps: json['gps'] as bool,
      sunroof: json['sunroof'] as bool,
      camara: json['camara'] as bool,
      comentario: json['comentario'] as String,
      fecha: json['fecha'] != null
          ? DateTime.parse(json['fecha'] as String)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'correo': correo,
      'telefono': telefono,
      'marca': marca,
      'modelo': modelo,
      'color': color,
      'transmision': transmision,
      'anio': anio,
      'gps': gps,
      'sunroof': sunroof,
      'camara': camara,
      'comentario': comentario,
      'fecha': fecha.toIso8601String(),
    };
  }
}
