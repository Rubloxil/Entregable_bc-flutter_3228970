/// Comportamiento compartido para entidades con fecha de creación.
///
/// Este mixin ya está completo, no necesita modificarse.
mixin Timestamped {
  DateTime get createdAt;

  bool get isRecent => DateTime.now().difference(createdAt).inDays < 7;
}
