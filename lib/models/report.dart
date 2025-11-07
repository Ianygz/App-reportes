class Report {
  final String titulo;
  final String descripcion;
  final String fecha;
Report({
  required this.titulo,
  required this.descripcion,
  required this.fecha,
});
factory Report.fromJson(Map<String, dynamic> json){
  return Report(
    titulo: json['titulo'],
    descripcion: json['descripcion'],
    fecha: json['fecha'],
  );
}
}