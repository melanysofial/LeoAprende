import 'package:firebase_core/firebase_core.dart';

import '../core/errors/app_exception.dart';

AppException mapFirebaseError(FirebaseException error) {
  switch (error.code) {
    case 'permission-denied':
      return const AppException(
        code: 'permission-denied',
        message: 'Acceso denegado.',
      );
    case 'unavailable':
      return const AppException(
        code: 'unavailable',
        message: 'Servicio no disponible. Intenta luego.',
      );
    case 'not-found':
      return const AppException(
        code: 'not-found',
        message: 'No se encontro el recurso.',
      );
    case 'network-request-failed':
      return const AppException(
        code: 'network-request-failed',
        message: 'Sin conexion a internet.',
      );
    default:
      return AppException(
        code: error.code,
        message: error.message ?? 'Error inesperado.',
      );
  }
}
