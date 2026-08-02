import 'package:postgres/postgres.dart';

class DatabaseService {
  // Instancia única (privada)
  static DatabaseService? _instance;
  
  // Objeto de conexión interno
  late final Connection _conn;

  // Constructor privado para evitar instanciación externa directa
  DatabaseService._(this._conn);

  /// Getter para acceder a la conexión desde cualquier parte de la app
  Connection get connection => _conn;

  /// Método estático para inicializar y/o obtener la instancia única
  static Future<DatabaseService> getInstance({String? password}) async {
    if (_instance == null) {
      if (password == null) {
        throw 'No password provided';
      }
      final conn = await Connection.open(
        Endpoint(
          host: 'localhost',
          database: 'northwind',
          username: 'postgres',
          password: 'postgres',
        ),
        // Servidor local sin SSL
        settings: ConnectionSettings(sslMode: SslMode.disable),
      );

      _instance = DatabaseService._(conn);
    }
    return _instance!;
  }

  /// Opcional: Método para cerrar la conexión al apagar la app
  static Future<void> close() async {
    if (_instance != null) {
      await _instance!._conn.close();
      _instance = null;
    }
  }
}