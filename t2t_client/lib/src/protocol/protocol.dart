/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'allocation.dart' as _i70eeorf;
import 'area.dart' as _i5gtkc5a;
import 'assessment.dart' as _iqiwksgs;
import 'capacity.dart' as _igok3f95;
import 'commercial.dart' as _i4ib3a9a;
import 'demo_session.dart' as _ixph65uk;
import 'event.dart' as _iu57571s;
import 'incident.dart' as _iy4wsyyx;
import 'ledger.dart' as _iv3u7po0;
import 'listing.dart' as _ir9e9w84;
import 'member.dart' as _i7zhj6lg;
import 'outbox.dart' as _ic57svhg;
import 'plan.dart' as _ipaifbkf;
import 'points.dart' as _ilxpsika;
import 'receipt.dart' as _iycfxok2;
import 'report.dart' as _i2t8i3ij;
import 'trip.dart' as _itnschwf;
import 'window.dart' as _i8hyh43n;
export 'allocation.dart';
export 'area.dart';
export 'assessment.dart';
export 'capacity.dart';
export 'commercial.dart';
export 'demo_session.dart';
export 'event.dart';
export 'incident.dart';
export 'ledger.dart';
export 'listing.dart';
export 'member.dart';
export 'outbox.dart';
export 'plan.dart';
export 'points.dart';
export 'receipt.dart';
export 'report.dart';
export 'trip.dart';
export 'window.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_i70eeorf.Allocation>,
          _isc.getType<_i5gtkc5a.PilotArea>,
          _isc.getType<_iqiwksgs.Assessment>,
          _isc.getType<_igok3f95.Capacity>,
          _isc.getType<_i4ib3a9a.CommercialRecord>,
          _isc.getType<_ixph65uk.DemoSession>,
          _isc.getType<_iu57571s.ExchangeEvent>,
          _isc.getType<_iy4wsyyx.Incident>,
          _isc.getType<_iv3u7po0.LedgerEntry>,
          _isc.getType<_ir9e9w84.Listing>,
          _isc.getType<_i7zhj6lg.Member>,
          _isc.getType<_ic57svhg.Outbox>,
          _isc.getType<_ipaifbkf.Plan>,
          _isc.getType<_ilxpsika.PointsEntry>,
          _isc.getType<_iycfxok2.Receipt>,
          _isc.getType<_i2t8i3ij.HotspotReport>,
          _isc.getType<_itnschwf.Trip>,
          _isc.getType<_i8hyh43n.BidWindow>,
          _isc.getType<_i70eeorf.Allocation?>,
          _isc.getType<_i5gtkc5a.PilotArea?>,
          _isc.getType<_iqiwksgs.Assessment?>,
          _isc.getType<_igok3f95.Capacity?>,
          _isc.getType<_i4ib3a9a.CommercialRecord?>,
          _isc.getType<_ixph65uk.DemoSession?>,
          _isc.getType<_iu57571s.ExchangeEvent?>,
          _isc.getType<_iy4wsyyx.Incident?>,
          _isc.getType<_iv3u7po0.LedgerEntry?>,
          _isc.getType<_ir9e9w84.Listing?>,
          _isc.getType<_i7zhj6lg.Member?>,
          _isc.getType<_ic57svhg.Outbox?>,
          _isc.getType<_ipaifbkf.Plan?>,
          _isc.getType<_ilxpsika.PointsEntry?>,
          _isc.getType<_iycfxok2.Receipt?>,
          _isc.getType<_i2t8i3ij.HotspotReport?>,
          _isc.getType<_itnschwf.Trip?>,
          _isc.getType<_i8hyh43n.BidWindow?>,
        ],
        modules: const [],
        classNames: const [
          'Allocation',
          'PilotArea',
          'Assessment',
          'Capacity',
          'CommercialRecord',
          'DemoSession',
          'ExchangeEvent',
          'Incident',
          'LedgerEntry',
          'Listing',
          'Member',
          'Outbox',
          'Plan',
          'PointsEntry',
          'Receipt',
          'HotspotReport',
          'Trip',
          'BidWindow',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(dynamic data, [Type? t]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i70eeorf.Allocation) {
      return _i70eeorf.Allocation.fromJson(data) as T;
    }
    if (t == _i5gtkc5a.PilotArea) {
      return _i5gtkc5a.PilotArea.fromJson(data) as T;
    }
    if (t == _iqiwksgs.Assessment) {
      return _iqiwksgs.Assessment.fromJson(data) as T;
    }
    if (t == _igok3f95.Capacity) {
      return _igok3f95.Capacity.fromJson(data) as T;
    }
    if (t == _i4ib3a9a.CommercialRecord) {
      return _i4ib3a9a.CommercialRecord.fromJson(data) as T;
    }
    if (t == _ixph65uk.DemoSession) {
      return _ixph65uk.DemoSession.fromJson(data) as T;
    }
    if (t == _iu57571s.ExchangeEvent) {
      return _iu57571s.ExchangeEvent.fromJson(data) as T;
    }
    if (t == _iy4wsyyx.Incident) {
      return _iy4wsyyx.Incident.fromJson(data) as T;
    }
    if (t == _iv3u7po0.LedgerEntry) {
      return _iv3u7po0.LedgerEntry.fromJson(data) as T;
    }
    if (t == _ir9e9w84.Listing) {
      return _ir9e9w84.Listing.fromJson(data) as T;
    }
    if (t == _i7zhj6lg.Member) {
      return _i7zhj6lg.Member.fromJson(data) as T;
    }
    if (t == _ic57svhg.Outbox) {
      return _ic57svhg.Outbox.fromJson(data) as T;
    }
    if (t == _ipaifbkf.Plan) {
      return _ipaifbkf.Plan.fromJson(data) as T;
    }
    if (t == _ilxpsika.PointsEntry) {
      return _ilxpsika.PointsEntry.fromJson(data) as T;
    }
    if (t == _iycfxok2.Receipt) {
      return _iycfxok2.Receipt.fromJson(data) as T;
    }
    if (t == _i2t8i3ij.HotspotReport) {
      return _i2t8i3ij.HotspotReport.fromJson(data) as T;
    }
    if (t == _itnschwf.Trip) {
      return _itnschwf.Trip.fromJson(data) as T;
    }
    if (t == _i8hyh43n.BidWindow) {
      return _i8hyh43n.BidWindow.fromJson(data) as T;
    }
    if (t == _isc.getType<_i70eeorf.Allocation?>()) {
      return (data != null ? _i70eeorf.Allocation.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i5gtkc5a.PilotArea?>()) {
      return (data != null ? _i5gtkc5a.PilotArea.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iqiwksgs.Assessment?>()) {
      return (data != null ? _iqiwksgs.Assessment.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_igok3f95.Capacity?>()) {
      return (data != null ? _igok3f95.Capacity.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i4ib3a9a.CommercialRecord?>()) {
      return (data != null ? _i4ib3a9a.CommercialRecord.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ixph65uk.DemoSession?>()) {
      return (data != null ? _ixph65uk.DemoSession.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iu57571s.ExchangeEvent?>()) {
      return (data != null ? _iu57571s.ExchangeEvent.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iy4wsyyx.Incident?>()) {
      return (data != null ? _iy4wsyyx.Incident.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iv3u7po0.LedgerEntry?>()) {
      return (data != null ? _iv3u7po0.LedgerEntry.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ir9e9w84.Listing?>()) {
      return (data != null ? _ir9e9w84.Listing.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i7zhj6lg.Member?>()) {
      return (data != null ? _i7zhj6lg.Member.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ic57svhg.Outbox?>()) {
      return (data != null ? _ic57svhg.Outbox.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ipaifbkf.Plan?>()) {
      return (data != null ? _ipaifbkf.Plan.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ilxpsika.PointsEntry?>()) {
      return (data != null ? _ilxpsika.PointsEntry.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iycfxok2.Receipt?>()) {
      return (data != null ? _iycfxok2.Receipt.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i2t8i3ij.HotspotReport?>()) {
      return (data != null ? _i2t8i3ij.HotspotReport.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_itnschwf.Trip?>()) {
      return (data != null ? _itnschwf.Trip.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i8hyh43n.BidWindow?>()) {
      return (data != null ? _i8hyh43n.BidWindow.fromJson(data) : null) as T;
    }
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i70eeorf.Allocation => 'Allocation',
      _i5gtkc5a.PilotArea => 'PilotArea',
      _iqiwksgs.Assessment => 'Assessment',
      _igok3f95.Capacity => 'Capacity',
      _i4ib3a9a.CommercialRecord => 'CommercialRecord',
      _ixph65uk.DemoSession => 'DemoSession',
      _iu57571s.ExchangeEvent => 'ExchangeEvent',
      _iy4wsyyx.Incident => 'Incident',
      _iv3u7po0.LedgerEntry => 'LedgerEntry',
      _ir9e9w84.Listing => 'Listing',
      _i7zhj6lg.Member => 'Member',
      _ic57svhg.Outbox => 'Outbox',
      _ipaifbkf.Plan => 'Plan',
      _ilxpsika.PointsEntry => 'PointsEntry',
      _iycfxok2.Receipt => 'Receipt',
      _i2t8i3ij.HotspotReport => 'HotspotReport',
      _itnschwf.Trip => 'Trip',
      _i8hyh43n.BidWindow => 'BidWindow',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('t2t.', '');
    }

    switch (data) {
      case _i70eeorf.Allocation():
        return 'Allocation';
      case _i5gtkc5a.PilotArea():
        return 'PilotArea';
      case _iqiwksgs.Assessment():
        return 'Assessment';
      case _igok3f95.Capacity():
        return 'Capacity';
      case _i4ib3a9a.CommercialRecord():
        return 'CommercialRecord';
      case _ixph65uk.DemoSession():
        return 'DemoSession';
      case _iu57571s.ExchangeEvent():
        return 'ExchangeEvent';
      case _iy4wsyyx.Incident():
        return 'Incident';
      case _iv3u7po0.LedgerEntry():
        return 'LedgerEntry';
      case _ir9e9w84.Listing():
        return 'Listing';
      case _i7zhj6lg.Member():
        return 'Member';
      case _ic57svhg.Outbox():
        return 'Outbox';
      case _ipaifbkf.Plan():
        return 'Plan';
      case _ilxpsika.PointsEntry():
        return 'PointsEntry';
      case _iycfxok2.Receipt():
        return 'Receipt';
      case _i2t8i3ij.HotspotReport():
        return 'HotspotReport';
      case _itnschwf.Trip():
        return 'Trip';
      case _i8hyh43n.BidWindow():
        return 'BidWindow';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Allocation') {
      return deserialize<_i70eeorf.Allocation>(data['data']);
    }
    if (dataClassName == 'PilotArea') {
      return deserialize<_i5gtkc5a.PilotArea>(data['data']);
    }
    if (dataClassName == 'Assessment') {
      return deserialize<_iqiwksgs.Assessment>(data['data']);
    }
    if (dataClassName == 'Capacity') {
      return deserialize<_igok3f95.Capacity>(data['data']);
    }
    if (dataClassName == 'CommercialRecord') {
      return deserialize<_i4ib3a9a.CommercialRecord>(data['data']);
    }
    if (dataClassName == 'DemoSession') {
      return deserialize<_ixph65uk.DemoSession>(data['data']);
    }
    if (dataClassName == 'ExchangeEvent') {
      return deserialize<_iu57571s.ExchangeEvent>(data['data']);
    }
    if (dataClassName == 'Incident') {
      return deserialize<_iy4wsyyx.Incident>(data['data']);
    }
    if (dataClassName == 'LedgerEntry') {
      return deserialize<_iv3u7po0.LedgerEntry>(data['data']);
    }
    if (dataClassName == 'Listing') {
      return deserialize<_ir9e9w84.Listing>(data['data']);
    }
    if (dataClassName == 'Member') {
      return deserialize<_i7zhj6lg.Member>(data['data']);
    }
    if (dataClassName == 'Outbox') {
      return deserialize<_ic57svhg.Outbox>(data['data']);
    }
    if (dataClassName == 'Plan') {
      return deserialize<_ipaifbkf.Plan>(data['data']);
    }
    if (dataClassName == 'PointsEntry') {
      return deserialize<_ilxpsika.PointsEntry>(data['data']);
    }
    if (dataClassName == 'Receipt') {
      return deserialize<_iycfxok2.Receipt>(data['data']);
    }
    if (dataClassName == 'HotspotReport') {
      return deserialize<_i2t8i3ij.HotspotReport>(data['data']);
    }
    if (dataClassName == 'Trip') {
      return deserialize<_itnschwf.Trip>(data['data']);
    }
    if (dataClassName == 'BidWindow') {
      return deserialize<_i8hyh43n.BidWindow>(data['data']);
    }
    return super.deserializeByClassName(data);
  }

  @override
  String getModuleName() => 't2t';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
