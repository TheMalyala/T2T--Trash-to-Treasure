/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// Structured domain error raised by ReLoop endpoints.
abstract class ReLoopException
    implements
        _isc.SerializableException,
        _isc.SerializableModel,
        _isc.ProtocolSerialization {
  ReLoopException._({
    required this.message,
    required this.code,
    required this.statusCode,
  });

  factory ReLoopException({
    required String message,
    required String code,
    required int statusCode,
  }) = _ReLoopExceptionImpl;

  factory ReLoopException.fromJson(Map<String, dynamic> jsonSerialization) {
    return ReLoopException(
      message: jsonSerialization['message'] as String,
      code: jsonSerialization['code'] as String,
      statusCode: jsonSerialization['statusCode'] as int,
    );
  }

  String message;

  String code;

  int statusCode;

  /// Returns a shallow copy of this [ReLoopException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ReLoopException copyWith({
    String? message,
    String? code,
    int? statusCode,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ReLoopException',
      'message': message,
      'code': code,
      'statusCode': statusCode,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ReLoopException',
      'message': message,
      'code': code,
      'statusCode': statusCode,
    };
  }

  @override
  String toString() {
    return 'ReLoopException(message: $message, code: $code, statusCode: $statusCode)';
  }
}

class _ReLoopExceptionImpl extends ReLoopException {
  _ReLoopExceptionImpl({
    required String message,
    required String code,
    required int statusCode,
  }) : super._(
         message: message,
         code: code,
         statusCode: statusCode,
       );

  /// Returns a shallow copy of this [ReLoopException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ReLoopException copyWith({
    String? message,
    String? code,
    int? statusCode,
  }) {
    return ReLoopException(
      message: message ?? this.message,
      code: code ?? this.code,
      statusCode: statusCode ?? this.statusCode,
    );
  }
}
