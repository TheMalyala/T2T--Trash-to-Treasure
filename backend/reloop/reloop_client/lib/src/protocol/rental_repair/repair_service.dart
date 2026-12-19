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

/// Repair or refurbishment service offered on the circular platform.
abstract class RepairService
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RepairService._({
    this.id,
    required this.providerId,
    required this.title,
    required this.description,
    required this.specialty,
    required this.supportedCategoriesJson,
    required this.baseFee,
    required this.location,
    int? turnaroundDays,
    double? ratingAvg,
    String? status,
    required this.createdAt,
    required this.updatedAt,
  }) : turnaroundDays = turnaroundDays ?? 3,
       ratingAvg = ratingAvg ?? 5.0,
       status = status ?? 'active';

  factory RepairService({
    int? id,
    required int providerId,
    required String title,
    required String description,
    required String specialty,
    required String supportedCategoriesJson,
    required double baseFee,
    required String location,
    int? turnaroundDays,
    double? ratingAvg,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _RepairServiceImpl;

  factory RepairService.fromJson(Map<String, dynamic> jsonSerialization) {
    return RepairService(
      id: jsonSerialization['id'] as int?,
      providerId: jsonSerialization['providerId'] as int,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      specialty: jsonSerialization['specialty'] as String,
      supportedCategoriesJson:
          jsonSerialization['supportedCategoriesJson'] as String,
      baseFee: (jsonSerialization['baseFee'] as num).toDouble(),
      location: jsonSerialization['location'] as String,
      turnaroundDays: jsonSerialization['turnaroundDays'] as int?,
      ratingAvg: (jsonSerialization['ratingAvg'] as num?)?.toDouble(),
      status: jsonSerialization['status'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int providerId;

  String title;

  String description;

  String specialty;

  String supportedCategoriesJson;

  double baseFee;

  String location;

  int turnaroundDays;

  double ratingAvg;

  String status;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [RepairService]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RepairService copyWith({
    int? id,
    int? providerId,
    String? title,
    String? description,
    String? specialty,
    String? supportedCategoriesJson,
    double? baseFee,
    String? location,
    int? turnaroundDays,
    double? ratingAvg,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RepairService',
      if (id != null) 'id': id,
      'providerId': providerId,
      'title': title,
      'description': description,
      'specialty': specialty,
      'supportedCategoriesJson': supportedCategoriesJson,
      'baseFee': baseFee,
      'location': location,
      'turnaroundDays': turnaroundDays,
      'ratingAvg': ratingAvg,
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RepairService',
      if (id != null) 'id': id,
      'providerId': providerId,
      'title': title,
      'description': description,
      'specialty': specialty,
      'supportedCategoriesJson': supportedCategoriesJson,
      'baseFee': baseFee,
      'location': location,
      'turnaroundDays': turnaroundDays,
      'ratingAvg': ratingAvg,
      'status': status,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RepairServiceImpl extends RepairService {
  _RepairServiceImpl({
    int? id,
    required int providerId,
    required String title,
    required String description,
    required String specialty,
    required String supportedCategoriesJson,
    required double baseFee,
    required String location,
    int? turnaroundDays,
    double? ratingAvg,
    String? status,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         providerId: providerId,
         title: title,
         description: description,
         specialty: specialty,
         supportedCategoriesJson: supportedCategoriesJson,
         baseFee: baseFee,
         location: location,
         turnaroundDays: turnaroundDays,
         ratingAvg: ratingAvg,
         status: status,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [RepairService]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RepairService copyWith({
    Object? id = _Undefined,
    int? providerId,
    String? title,
    String? description,
    String? specialty,
    String? supportedCategoriesJson,
    double? baseFee,
    String? location,
    int? turnaroundDays,
    double? ratingAvg,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return RepairService(
      id: id is int? ? id : this.id,
      providerId: providerId ?? this.providerId,
      title: title ?? this.title,
      description: description ?? this.description,
      specialty: specialty ?? this.specialty,
      supportedCategoriesJson:
          supportedCategoriesJson ?? this.supportedCategoriesJson,
      baseFee: baseFee ?? this.baseFee,
      location: location ?? this.location,
      turnaroundDays: turnaroundDays ?? this.turnaroundDays,
      ratingAvg: ratingAvg ?? this.ratingAvg,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
