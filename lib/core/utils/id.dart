import 'package:uuid/uuid.dart';

const Uuid _uuid = Uuid();

/// UUIDv4 — used for all entity ids so local and (future) remote rows can
/// be matched without autoincrement collisions.
String newId() => _uuid.v4();
