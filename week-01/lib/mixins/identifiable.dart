/// Comportamiento compartido para entidades con un identificador.
///
/// Este mixin ya está completo, es la pieza reutilizable que el modelo
/// `Item` usa.
mixin Identifiable {
  String get id;

  String get shortId => id.length <= 6 ? id : id.substring(0, 6);
}
