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
import 'package:reloop_client/src/protocol/exchange/resource_match.dart'
    as _i56o62fi;
import 'package:reloop_client/src/protocol/materials/material_category.dart'
    as _ihiocatn;
import 'package:reloop_client/src/protocol/network/network_node.dart'
    as _i1qs8670;
import 'package:reloop_client/src/protocol/network/network_route.dart'
    as _i9pig161;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'admin/admin_action.dart' as _ianf0fix;
import 'admin/facility.dart' as _i1mfy6ui;
import 'admin/platform_analytics.dart' as _insme339;
import 'collections/collection_assignment.dart' as _ipofitcz;
import 'collections/collection_record.dart' as _iwcvllwy;
import 'collections/collection_request.dart' as _i1v8viqg;
import 'collections/quantity_verification.dart' as _ikltdpgt;
import 'community/dispute.dart' as _i35njtlz;
import 'community/dispute_evidence.dart' as _ibldjz7o;
import 'community/notification_record.dart' as _ikyhqrrx;
import 'community/rating.dart' as _itn2bexk;
import 'community/review.dart' as _i7zns5wi;
import 'community/reward.dart' as _iovsrcvu;
import 'community/reward_transaction.dart' as _itxcv3i7;
import 'dtos/ai_price_estimate.dart' as _ie7uut7x;
import 'dtos/ai_recommendation.dart' as _i1w1ol64;
import 'dtos/auth_response.dart' as _i2j37ato;
import 'dtos/collector_profile_dto.dart' as _iofp1ruf;
import 'dtos/marketplace_listing_dto.dart' as _io2u2oww;
import 'dtos/pickup_summary_dto.dart' as _ijgk0gby;
import 'dtos/producer_analytics.dart' as _iyy21xme;
import 'dtos/reloop_exception.dart' as _ixv66015;
import 'dtos/trace_checkpoint_dto.dart' as _ifxx1j4w;
import 'dtos/trace_record_dto.dart' as _ia828rrb;
import 'dtos/user_public_dto.dart' as _isr8xjzr;
import 'exchange/industry.dart' as _i2ayza77;
import 'exchange/industry_requirement.dart' as _ihb6fas7;
import 'exchange/material_pooling.dart' as _i34xujfw;
import 'exchange/resource_match.dart' as _imfwsxr2;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'materials/material.dart' as _itanw9h7;
import 'materials/material_batch.dart' as _i0oem7sp;
import 'materials/material_category.dart' as _i8yl353r;
import 'materials/material_image.dart' as _iirhkg3l;
import 'materials/material_requirement.dart' as _isf5u1dq;
import 'network/network_node.dart' as _ijwwgnmp;
import 'network/network_route.dart' as _ikv8uajs;
import 'rental_repair/rental_listing.dart' as _ip3a7l1m;
import 'rental_repair/rental_request.dart' as _i79ruvvy;
import 'rental_repair/repair_request.dart' as _i74fmbyy;
import 'rental_repair/repair_service.dart' as _ie7et56o;
import 'tracking/batch_split.dart' as _i006hbv2;
import 'tracking/material_history.dart' as _imyaxdk3;
import 'tracking/material_lifecycle.dart' as _itooyipz;
import 'tracking/material_transfer.dart' as _iw8xqqii;
import 'tracking/qr_tracking.dart' as _igpxwsoi;
import 'transactions/counter_offer.dart' as _ihikx7h9;
import 'transactions/offer.dart' as _it89x3nj;
import 'transactions/order_record.dart' as _ipirvw0f;
import 'transactions/payment_record.dart' as _ia5sozf5;
import 'transactions/transaction_record.dart' as _ikl97cuv;
import 'users/app_user.dart' as _iczy18ft;
import 'users/business_profile.dart' as _i0ciu1og;
import 'users/user_profile.dart' as _if1uqcdu;
import 'users/user_role.dart' as _iyk67ys5;
import 'users/verification_document.dart' as _i75tgrzc;
export 'admin/admin_action.dart';
export 'admin/facility.dart';
export 'admin/platform_analytics.dart';
export 'collections/collection_assignment.dart';
export 'collections/collection_record.dart';
export 'collections/collection_request.dart';
export 'collections/quantity_verification.dart';
export 'community/dispute.dart';
export 'community/dispute_evidence.dart';
export 'community/notification_record.dart';
export 'community/rating.dart';
export 'community/review.dart';
export 'community/reward.dart';
export 'community/reward_transaction.dart';
export 'dtos/ai_price_estimate.dart';
export 'dtos/ai_recommendation.dart';
export 'dtos/auth_response.dart';
export 'dtos/collector_profile_dto.dart';
export 'dtos/marketplace_listing_dto.dart';
export 'dtos/pickup_summary_dto.dart';
export 'dtos/producer_analytics.dart';
export 'dtos/reloop_exception.dart';
export 'dtos/trace_checkpoint_dto.dart';
export 'dtos/trace_record_dto.dart';
export 'dtos/user_public_dto.dart';
export 'exchange/industry.dart';
export 'exchange/industry_requirement.dart';
export 'exchange/material_pooling.dart';
export 'exchange/resource_match.dart';
export 'greetings/greeting.dart';
export 'materials/material.dart';
export 'materials/material_batch.dart';
export 'materials/material_category.dart';
export 'materials/material_image.dart';
export 'materials/material_requirement.dart';
export 'network/network_node.dart';
export 'network/network_route.dart';
export 'rental_repair/rental_listing.dart';
export 'rental_repair/rental_request.dart';
export 'rental_repair/repair_request.dart';
export 'rental_repair/repair_service.dart';
export 'tracking/batch_split.dart';
export 'tracking/material_history.dart';
export 'tracking/material_lifecycle.dart';
export 'tracking/material_transfer.dart';
export 'tracking/qr_tracking.dart';
export 'transactions/counter_offer.dart';
export 'transactions/offer.dart';
export 'transactions/order_record.dart';
export 'transactions/payment_record.dart';
export 'transactions/transaction_record.dart';
export 'users/app_user.dart';
export 'users/business_profile.dart';
export 'users/user_profile.dart';
export 'users/user_role.dart';
export 'users/verification_document.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_ianf0fix.AdminAction>,
          _isc.getType<_i1mfy6ui.Facility>,
          _isc.getType<_insme339.PlatformAnalytics>,
          _isc.getType<_ipofitcz.CollectionAssignment>,
          _isc.getType<_iwcvllwy.CollectionRecord>,
          _isc.getType<_i1v8viqg.CollectionRequest>,
          _isc.getType<_ikltdpgt.QuantityVerification>,
          _isc.getType<_i35njtlz.Dispute>,
          _isc.getType<_ibldjz7o.DisputeEvidence>,
          _isc.getType<_ikyhqrrx.NotificationRecord>,
          _isc.getType<_itn2bexk.Rating>,
          _isc.getType<_i7zns5wi.Review>,
          _isc.getType<_iovsrcvu.Reward>,
          _isc.getType<_itxcv3i7.RewardTransaction>,
          _isc.getType<_ie7uut7x.AiPriceEstimate>,
          _isc.getType<_i1w1ol64.AiRecommendation>,
          _isc.getType<_i2j37ato.AuthResponse>,
          _isc.getType<_iofp1ruf.CollectorProfileDto>,
          _isc.getType<_io2u2oww.MarketplaceListingDto>,
          _isc.getType<_ijgk0gby.PickupSummaryDto>,
          _isc.getType<_iyy21xme.ProducerAnalytics>,
          _isc.getType<_ixv66015.ReLoopException>,
          _isc.getType<_ifxx1j4w.TraceCheckpointDto>,
          _isc.getType<_ia828rrb.TraceRecordDto>,
          _isc.getType<_isr8xjzr.UserPublicDto>,
          _isc.getType<_i2ayza77.Industry>,
          _isc.getType<_ihb6fas7.IndustryRequirement>,
          _isc.getType<_i34xujfw.MaterialPooling>,
          _isc.getType<_imfwsxr2.ResourceMatch>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_itanw9h7.Material>,
          _isc.getType<_i0oem7sp.MaterialBatch>,
          _isc.getType<_i8yl353r.MaterialCategory>,
          _isc.getType<_iirhkg3l.MaterialImage>,
          _isc.getType<_isf5u1dq.MaterialRequirement>,
          _isc.getType<_ijwwgnmp.NetworkNode>,
          _isc.getType<_ikv8uajs.NetworkRoute>,
          _isc.getType<_ip3a7l1m.RentalListing>,
          _isc.getType<_i79ruvvy.RentalRequest>,
          _isc.getType<_i74fmbyy.RepairRequest>,
          _isc.getType<_ie7et56o.RepairService>,
          _isc.getType<_i006hbv2.BatchSplit>,
          _isc.getType<_imyaxdk3.MaterialHistory>,
          _isc.getType<_itooyipz.MaterialLifecycle>,
          _isc.getType<_iw8xqqii.MaterialTransfer>,
          _isc.getType<_igpxwsoi.QRTracking>,
          _isc.getType<_ihikx7h9.CounterOffer>,
          _isc.getType<_it89x3nj.Offer>,
          _isc.getType<_ipirvw0f.OrderRecord>,
          _isc.getType<_ia5sozf5.PaymentRecord>,
          _isc.getType<_ikl97cuv.TransactionRecord>,
          _isc.getType<_iczy18ft.AppUser>,
          _isc.getType<_i0ciu1og.BusinessProfile>,
          _isc.getType<_if1uqcdu.UserProfile>,
          _isc.getType<_iyk67ys5.UserRoleAssignment>,
          _isc.getType<_i75tgrzc.VerificationDocument>,
          _isc.getType<_ianf0fix.AdminAction?>,
          _isc.getType<_i1mfy6ui.Facility?>,
          _isc.getType<_insme339.PlatformAnalytics?>,
          _isc.getType<_ipofitcz.CollectionAssignment?>,
          _isc.getType<_iwcvllwy.CollectionRecord?>,
          _isc.getType<_i1v8viqg.CollectionRequest?>,
          _isc.getType<_ikltdpgt.QuantityVerification?>,
          _isc.getType<_i35njtlz.Dispute?>,
          _isc.getType<_ibldjz7o.DisputeEvidence?>,
          _isc.getType<_ikyhqrrx.NotificationRecord?>,
          _isc.getType<_itn2bexk.Rating?>,
          _isc.getType<_i7zns5wi.Review?>,
          _isc.getType<_iovsrcvu.Reward?>,
          _isc.getType<_itxcv3i7.RewardTransaction?>,
          _isc.getType<_ie7uut7x.AiPriceEstimate?>,
          _isc.getType<_i1w1ol64.AiRecommendation?>,
          _isc.getType<_i2j37ato.AuthResponse?>,
          _isc.getType<_iofp1ruf.CollectorProfileDto?>,
          _isc.getType<_io2u2oww.MarketplaceListingDto?>,
          _isc.getType<_ijgk0gby.PickupSummaryDto?>,
          _isc.getType<_iyy21xme.ProducerAnalytics?>,
          _isc.getType<_ixv66015.ReLoopException?>,
          _isc.getType<_ifxx1j4w.TraceCheckpointDto?>,
          _isc.getType<_ia828rrb.TraceRecordDto?>,
          _isc.getType<_isr8xjzr.UserPublicDto?>,
          _isc.getType<_i2ayza77.Industry?>,
          _isc.getType<_ihb6fas7.IndustryRequirement?>,
          _isc.getType<_i34xujfw.MaterialPooling?>,
          _isc.getType<_imfwsxr2.ResourceMatch?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_itanw9h7.Material?>,
          _isc.getType<_i0oem7sp.MaterialBatch?>,
          _isc.getType<_i8yl353r.MaterialCategory?>,
          _isc.getType<_iirhkg3l.MaterialImage?>,
          _isc.getType<_isf5u1dq.MaterialRequirement?>,
          _isc.getType<_ijwwgnmp.NetworkNode?>,
          _isc.getType<_ikv8uajs.NetworkRoute?>,
          _isc.getType<_ip3a7l1m.RentalListing?>,
          _isc.getType<_i79ruvvy.RentalRequest?>,
          _isc.getType<_i74fmbyy.RepairRequest?>,
          _isc.getType<_ie7et56o.RepairService?>,
          _isc.getType<_i006hbv2.BatchSplit?>,
          _isc.getType<_imyaxdk3.MaterialHistory?>,
          _isc.getType<_itooyipz.MaterialLifecycle?>,
          _isc.getType<_iw8xqqii.MaterialTransfer?>,
          _isc.getType<_igpxwsoi.QRTracking?>,
          _isc.getType<_ihikx7h9.CounterOffer?>,
          _isc.getType<_it89x3nj.Offer?>,
          _isc.getType<_ipirvw0f.OrderRecord?>,
          _isc.getType<_ia5sozf5.PaymentRecord?>,
          _isc.getType<_ikl97cuv.TransactionRecord?>,
          _isc.getType<_iczy18ft.AppUser?>,
          _isc.getType<_i0ciu1og.BusinessProfile?>,
          _isc.getType<_if1uqcdu.UserProfile?>,
          _isc.getType<_iyk67ys5.UserRoleAssignment?>,
          _isc.getType<_i75tgrzc.VerificationDocument?>,
          _isc.getType<List<String>>,
          _isc.getType<List<_ifxx1j4w.TraceCheckpointDto>>,
          _isc.getType<List<_i56o62fi.ResourceMatch>>,
          _isc.getType<List<_ihiocatn.MaterialCategory>>,
          _isc.getType<List<_i1qs8670.NetworkNode>>,
          _isc.getType<List<_i9pig161.NetworkRoute>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'AdminAction',
          'Facility',
          'PlatformAnalytics',
          'CollectionAssignment',
          'CollectionRecord',
          'CollectionRequest',
          'QuantityVerification',
          'Dispute',
          'DisputeEvidence',
          'NotificationRecord',
          'Rating',
          'Review',
          'Reward',
          'RewardTransaction',
          'AiPriceEstimate',
          'AiRecommendation',
          'AuthResponse',
          'CollectorProfileDto',
          'MarketplaceListingDto',
          'PickupSummaryDto',
          'ProducerAnalytics',
          'ReLoopException',
          'TraceCheckpointDto',
          'TraceRecordDto',
          'UserPublicDto',
          'Industry',
          'IndustryRequirement',
          'MaterialPooling',
          'ResourceMatch',
          'Greeting',
          'Material',
          'MaterialBatch',
          'MaterialCategory',
          'MaterialImage',
          'MaterialRequirement',
          'NetworkNode',
          'NetworkRoute',
          'RentalListing',
          'RentalRequest',
          'RepairRequest',
          'RepairService',
          'BatchSplit',
          'MaterialHistory',
          'MaterialLifecycle',
          'MaterialTransfer',
          'QRTracking',
          'CounterOffer',
          'Offer',
          'OrderRecord',
          'PaymentRecord',
          'TransactionRecord',
          'AppUser',
          'BusinessProfile',
          'UserProfile',
          'UserRoleAssignment',
          'VerificationDocument',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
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

    if (t == _ianf0fix.AdminAction) {
      return _ianf0fix.AdminAction.fromJson(data) as T;
    }
    if (t == _i1mfy6ui.Facility) {
      return _i1mfy6ui.Facility.fromJson(data) as T;
    }
    if (t == _insme339.PlatformAnalytics) {
      return _insme339.PlatformAnalytics.fromJson(data) as T;
    }
    if (t == _ipofitcz.CollectionAssignment) {
      return _ipofitcz.CollectionAssignment.fromJson(data) as T;
    }
    if (t == _iwcvllwy.CollectionRecord) {
      return _iwcvllwy.CollectionRecord.fromJson(data) as T;
    }
    if (t == _i1v8viqg.CollectionRequest) {
      return _i1v8viqg.CollectionRequest.fromJson(data) as T;
    }
    if (t == _ikltdpgt.QuantityVerification) {
      return _ikltdpgt.QuantityVerification.fromJson(data) as T;
    }
    if (t == _i35njtlz.Dispute) {
      return _i35njtlz.Dispute.fromJson(data) as T;
    }
    if (t == _ibldjz7o.DisputeEvidence) {
      return _ibldjz7o.DisputeEvidence.fromJson(data) as T;
    }
    if (t == _ikyhqrrx.NotificationRecord) {
      return _ikyhqrrx.NotificationRecord.fromJson(data) as T;
    }
    if (t == _itn2bexk.Rating) {
      return _itn2bexk.Rating.fromJson(data) as T;
    }
    if (t == _i7zns5wi.Review) {
      return _i7zns5wi.Review.fromJson(data) as T;
    }
    if (t == _iovsrcvu.Reward) {
      return _iovsrcvu.Reward.fromJson(data) as T;
    }
    if (t == _itxcv3i7.RewardTransaction) {
      return _itxcv3i7.RewardTransaction.fromJson(data) as T;
    }
    if (t == _ie7uut7x.AiPriceEstimate) {
      return _ie7uut7x.AiPriceEstimate.fromJson(data) as T;
    }
    if (t == _i1w1ol64.AiRecommendation) {
      return _i1w1ol64.AiRecommendation.fromJson(data) as T;
    }
    if (t == _i2j37ato.AuthResponse) {
      return _i2j37ato.AuthResponse.fromJson(data) as T;
    }
    if (t == _iofp1ruf.CollectorProfileDto) {
      return _iofp1ruf.CollectorProfileDto.fromJson(data) as T;
    }
    if (t == _io2u2oww.MarketplaceListingDto) {
      return _io2u2oww.MarketplaceListingDto.fromJson(data) as T;
    }
    if (t == _ijgk0gby.PickupSummaryDto) {
      return _ijgk0gby.PickupSummaryDto.fromJson(data) as T;
    }
    if (t == _iyy21xme.ProducerAnalytics) {
      return _iyy21xme.ProducerAnalytics.fromJson(data) as T;
    }
    if (t == _ixv66015.ReLoopException) {
      return _ixv66015.ReLoopException.fromJson(data) as T;
    }
    if (t == _ifxx1j4w.TraceCheckpointDto) {
      return _ifxx1j4w.TraceCheckpointDto.fromJson(data) as T;
    }
    if (t == _ia828rrb.TraceRecordDto) {
      return _ia828rrb.TraceRecordDto.fromJson(data) as T;
    }
    if (t == _isr8xjzr.UserPublicDto) {
      return _isr8xjzr.UserPublicDto.fromJson(data) as T;
    }
    if (t == _i2ayza77.Industry) {
      return _i2ayza77.Industry.fromJson(data) as T;
    }
    if (t == _ihb6fas7.IndustryRequirement) {
      return _ihb6fas7.IndustryRequirement.fromJson(data) as T;
    }
    if (t == _i34xujfw.MaterialPooling) {
      return _i34xujfw.MaterialPooling.fromJson(data) as T;
    }
    if (t == _imfwsxr2.ResourceMatch) {
      return _imfwsxr2.ResourceMatch.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _itanw9h7.Material) {
      return _itanw9h7.Material.fromJson(data) as T;
    }
    if (t == _i0oem7sp.MaterialBatch) {
      return _i0oem7sp.MaterialBatch.fromJson(data) as T;
    }
    if (t == _i8yl353r.MaterialCategory) {
      return _i8yl353r.MaterialCategory.fromJson(data) as T;
    }
    if (t == _iirhkg3l.MaterialImage) {
      return _iirhkg3l.MaterialImage.fromJson(data) as T;
    }
    if (t == _isf5u1dq.MaterialRequirement) {
      return _isf5u1dq.MaterialRequirement.fromJson(data) as T;
    }
    if (t == _ijwwgnmp.NetworkNode) {
      return _ijwwgnmp.NetworkNode.fromJson(data) as T;
    }
    if (t == _ikv8uajs.NetworkRoute) {
      return _ikv8uajs.NetworkRoute.fromJson(data) as T;
    }
    if (t == _ip3a7l1m.RentalListing) {
      return _ip3a7l1m.RentalListing.fromJson(data) as T;
    }
    if (t == _i79ruvvy.RentalRequest) {
      return _i79ruvvy.RentalRequest.fromJson(data) as T;
    }
    if (t == _i74fmbyy.RepairRequest) {
      return _i74fmbyy.RepairRequest.fromJson(data) as T;
    }
    if (t == _ie7et56o.RepairService) {
      return _ie7et56o.RepairService.fromJson(data) as T;
    }
    if (t == _i006hbv2.BatchSplit) {
      return _i006hbv2.BatchSplit.fromJson(data) as T;
    }
    if (t == _imyaxdk3.MaterialHistory) {
      return _imyaxdk3.MaterialHistory.fromJson(data) as T;
    }
    if (t == _itooyipz.MaterialLifecycle) {
      return _itooyipz.MaterialLifecycle.fromJson(data) as T;
    }
    if (t == _iw8xqqii.MaterialTransfer) {
      return _iw8xqqii.MaterialTransfer.fromJson(data) as T;
    }
    if (t == _igpxwsoi.QRTracking) {
      return _igpxwsoi.QRTracking.fromJson(data) as T;
    }
    if (t == _ihikx7h9.CounterOffer) {
      return _ihikx7h9.CounterOffer.fromJson(data) as T;
    }
    if (t == _it89x3nj.Offer) {
      return _it89x3nj.Offer.fromJson(data) as T;
    }
    if (t == _ipirvw0f.OrderRecord) {
      return _ipirvw0f.OrderRecord.fromJson(data) as T;
    }
    if (t == _ia5sozf5.PaymentRecord) {
      return _ia5sozf5.PaymentRecord.fromJson(data) as T;
    }
    if (t == _ikl97cuv.TransactionRecord) {
      return _ikl97cuv.TransactionRecord.fromJson(data) as T;
    }
    if (t == _iczy18ft.AppUser) {
      return _iczy18ft.AppUser.fromJson(data) as T;
    }
    if (t == _i0ciu1og.BusinessProfile) {
      return _i0ciu1og.BusinessProfile.fromJson(data) as T;
    }
    if (t == _if1uqcdu.UserProfile) {
      return _if1uqcdu.UserProfile.fromJson(data) as T;
    }
    if (t == _iyk67ys5.UserRoleAssignment) {
      return _iyk67ys5.UserRoleAssignment.fromJson(data) as T;
    }
    if (t == _i75tgrzc.VerificationDocument) {
      return _i75tgrzc.VerificationDocument.fromJson(data) as T;
    }
    if (t == _isc.getType<_ianf0fix.AdminAction?>()) {
      return (data != null ? _ianf0fix.AdminAction.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i1mfy6ui.Facility?>()) {
      return (data != null ? _i1mfy6ui.Facility.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_insme339.PlatformAnalytics?>()) {
      return (data != null ? _insme339.PlatformAnalytics.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ipofitcz.CollectionAssignment?>()) {
      return (data != null
              ? _ipofitcz.CollectionAssignment.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iwcvllwy.CollectionRecord?>()) {
      return (data != null ? _iwcvllwy.CollectionRecord.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i1v8viqg.CollectionRequest?>()) {
      return (data != null ? _i1v8viqg.CollectionRequest.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ikltdpgt.QuantityVerification?>()) {
      return (data != null
              ? _ikltdpgt.QuantityVerification.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i35njtlz.Dispute?>()) {
      return (data != null ? _i35njtlz.Dispute.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ibldjz7o.DisputeEvidence?>()) {
      return (data != null ? _ibldjz7o.DisputeEvidence.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ikyhqrrx.NotificationRecord?>()) {
      return (data != null ? _ikyhqrrx.NotificationRecord.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_itn2bexk.Rating?>()) {
      return (data != null ? _itn2bexk.Rating.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i7zns5wi.Review?>()) {
      return (data != null ? _i7zns5wi.Review.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iovsrcvu.Reward?>()) {
      return (data != null ? _iovsrcvu.Reward.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_itxcv3i7.RewardTransaction?>()) {
      return (data != null ? _itxcv3i7.RewardTransaction.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ie7uut7x.AiPriceEstimate?>()) {
      return (data != null ? _ie7uut7x.AiPriceEstimate.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i1w1ol64.AiRecommendation?>()) {
      return (data != null ? _i1w1ol64.AiRecommendation.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i2j37ato.AuthResponse?>()) {
      return (data != null ? _i2j37ato.AuthResponse.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iofp1ruf.CollectorProfileDto?>()) {
      return (data != null
              ? _iofp1ruf.CollectorProfileDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_io2u2oww.MarketplaceListingDto?>()) {
      return (data != null
              ? _io2u2oww.MarketplaceListingDto.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ijgk0gby.PickupSummaryDto?>()) {
      return (data != null ? _ijgk0gby.PickupSummaryDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iyy21xme.ProducerAnalytics?>()) {
      return (data != null ? _iyy21xme.ProducerAnalytics.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ixv66015.ReLoopException?>()) {
      return (data != null ? _ixv66015.ReLoopException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ifxx1j4w.TraceCheckpointDto?>()) {
      return (data != null ? _ifxx1j4w.TraceCheckpointDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ia828rrb.TraceRecordDto?>()) {
      return (data != null ? _ia828rrb.TraceRecordDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_isr8xjzr.UserPublicDto?>()) {
      return (data != null ? _isr8xjzr.UserPublicDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i2ayza77.Industry?>()) {
      return (data != null ? _i2ayza77.Industry.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ihb6fas7.IndustryRequirement?>()) {
      return (data != null
              ? _ihb6fas7.IndustryRequirement.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i34xujfw.MaterialPooling?>()) {
      return (data != null ? _i34xujfw.MaterialPooling.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_imfwsxr2.ResourceMatch?>()) {
      return (data != null ? _imfwsxr2.ResourceMatch.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_itanw9h7.Material?>()) {
      return (data != null ? _itanw9h7.Material.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i0oem7sp.MaterialBatch?>()) {
      return (data != null ? _i0oem7sp.MaterialBatch.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i8yl353r.MaterialCategory?>()) {
      return (data != null ? _i8yl353r.MaterialCategory.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iirhkg3l.MaterialImage?>()) {
      return (data != null ? _iirhkg3l.MaterialImage.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_isf5u1dq.MaterialRequirement?>()) {
      return (data != null
              ? _isf5u1dq.MaterialRequirement.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ijwwgnmp.NetworkNode?>()) {
      return (data != null ? _ijwwgnmp.NetworkNode.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ikv8uajs.NetworkRoute?>()) {
      return (data != null ? _ikv8uajs.NetworkRoute.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ip3a7l1m.RentalListing?>()) {
      return (data != null ? _ip3a7l1m.RentalListing.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i79ruvvy.RentalRequest?>()) {
      return (data != null ? _i79ruvvy.RentalRequest.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i74fmbyy.RepairRequest?>()) {
      return (data != null ? _i74fmbyy.RepairRequest.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ie7et56o.RepairService?>()) {
      return (data != null ? _ie7et56o.RepairService.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i006hbv2.BatchSplit?>()) {
      return (data != null ? _i006hbv2.BatchSplit.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_imyaxdk3.MaterialHistory?>()) {
      return (data != null ? _imyaxdk3.MaterialHistory.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_itooyipz.MaterialLifecycle?>()) {
      return (data != null ? _itooyipz.MaterialLifecycle.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iw8xqqii.MaterialTransfer?>()) {
      return (data != null ? _iw8xqqii.MaterialTransfer.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_igpxwsoi.QRTracking?>()) {
      return (data != null ? _igpxwsoi.QRTracking.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ihikx7h9.CounterOffer?>()) {
      return (data != null ? _ihikx7h9.CounterOffer.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_it89x3nj.Offer?>()) {
      return (data != null ? _it89x3nj.Offer.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ipirvw0f.OrderRecord?>()) {
      return (data != null ? _ipirvw0f.OrderRecord.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ia5sozf5.PaymentRecord?>()) {
      return (data != null ? _ia5sozf5.PaymentRecord.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ikl97cuv.TransactionRecord?>()) {
      return (data != null ? _ikl97cuv.TransactionRecord.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iczy18ft.AppUser?>()) {
      return (data != null ? _iczy18ft.AppUser.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i0ciu1og.BusinessProfile?>()) {
      return (data != null ? _i0ciu1og.BusinessProfile.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_if1uqcdu.UserProfile?>()) {
      return (data != null ? _if1uqcdu.UserProfile.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iyk67ys5.UserRoleAssignment?>()) {
      return (data != null ? _iyk67ys5.UserRoleAssignment.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i75tgrzc.VerificationDocument?>()) {
      return (data != null
              ? _i75tgrzc.VerificationDocument.fromJson(data)
              : null)
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_ifxx1j4w.TraceCheckpointDto>) {
      return (data as List)
              .map((e) => deserialize<_ifxx1j4w.TraceCheckpointDto>(e))
              .toList()
          as T;
    }
    if (t == List<_i56o62fi.ResourceMatch>) {
      return (data as List)
              .map((e) => deserialize<_i56o62fi.ResourceMatch>(e))
              .toList()
          as T;
    }
    if (t == List<_ihiocatn.MaterialCategory>) {
      return (data as List)
              .map((e) => deserialize<_ihiocatn.MaterialCategory>(e))
              .toList()
          as T;
    }
    if (t == List<_i1qs8670.NetworkNode>) {
      return (data as List)
              .map((e) => deserialize<_i1qs8670.NetworkNode>(e))
              .toList()
          as T;
    }
    if (t == List<_i9pig161.NetworkRoute>) {
      return (data as List)
              .map((e) => deserialize<_i9pig161.NetworkRoute>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ianf0fix.AdminAction => 'AdminAction',
      _i1mfy6ui.Facility => 'Facility',
      _insme339.PlatformAnalytics => 'PlatformAnalytics',
      _ipofitcz.CollectionAssignment => 'CollectionAssignment',
      _iwcvllwy.CollectionRecord => 'CollectionRecord',
      _i1v8viqg.CollectionRequest => 'CollectionRequest',
      _ikltdpgt.QuantityVerification => 'QuantityVerification',
      _i35njtlz.Dispute => 'Dispute',
      _ibldjz7o.DisputeEvidence => 'DisputeEvidence',
      _ikyhqrrx.NotificationRecord => 'NotificationRecord',
      _itn2bexk.Rating => 'Rating',
      _i7zns5wi.Review => 'Review',
      _iovsrcvu.Reward => 'Reward',
      _itxcv3i7.RewardTransaction => 'RewardTransaction',
      _ie7uut7x.AiPriceEstimate => 'AiPriceEstimate',
      _i1w1ol64.AiRecommendation => 'AiRecommendation',
      _i2j37ato.AuthResponse => 'AuthResponse',
      _iofp1ruf.CollectorProfileDto => 'CollectorProfileDto',
      _io2u2oww.MarketplaceListingDto => 'MarketplaceListingDto',
      _ijgk0gby.PickupSummaryDto => 'PickupSummaryDto',
      _iyy21xme.ProducerAnalytics => 'ProducerAnalytics',
      _ixv66015.ReLoopException => 'ReLoopException',
      _ifxx1j4w.TraceCheckpointDto => 'TraceCheckpointDto',
      _ia828rrb.TraceRecordDto => 'TraceRecordDto',
      _isr8xjzr.UserPublicDto => 'UserPublicDto',
      _i2ayza77.Industry => 'Industry',
      _ihb6fas7.IndustryRequirement => 'IndustryRequirement',
      _i34xujfw.MaterialPooling => 'MaterialPooling',
      _imfwsxr2.ResourceMatch => 'ResourceMatch',
      _izw8z7ou.Greeting => 'Greeting',
      _itanw9h7.Material => 'Material',
      _i0oem7sp.MaterialBatch => 'MaterialBatch',
      _i8yl353r.MaterialCategory => 'MaterialCategory',
      _iirhkg3l.MaterialImage => 'MaterialImage',
      _isf5u1dq.MaterialRequirement => 'MaterialRequirement',
      _ijwwgnmp.NetworkNode => 'NetworkNode',
      _ikv8uajs.NetworkRoute => 'NetworkRoute',
      _ip3a7l1m.RentalListing => 'RentalListing',
      _i79ruvvy.RentalRequest => 'RentalRequest',
      _i74fmbyy.RepairRequest => 'RepairRequest',
      _ie7et56o.RepairService => 'RepairService',
      _i006hbv2.BatchSplit => 'BatchSplit',
      _imyaxdk3.MaterialHistory => 'MaterialHistory',
      _itooyipz.MaterialLifecycle => 'MaterialLifecycle',
      _iw8xqqii.MaterialTransfer => 'MaterialTransfer',
      _igpxwsoi.QRTracking => 'QRTracking',
      _ihikx7h9.CounterOffer => 'CounterOffer',
      _it89x3nj.Offer => 'Offer',
      _ipirvw0f.OrderRecord => 'OrderRecord',
      _ia5sozf5.PaymentRecord => 'PaymentRecord',
      _ikl97cuv.TransactionRecord => 'TransactionRecord',
      _iczy18ft.AppUser => 'AppUser',
      _i0ciu1og.BusinessProfile => 'BusinessProfile',
      _if1uqcdu.UserProfile => 'UserProfile',
      _iyk67ys5.UserRoleAssignment => 'UserRoleAssignment',
      _i75tgrzc.VerificationDocument => 'VerificationDocument',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('reloop.', '');
    }

    switch (data) {
      case _ianf0fix.AdminAction():
        return 'AdminAction';
      case _i1mfy6ui.Facility():
        return 'Facility';
      case _insme339.PlatformAnalytics():
        return 'PlatformAnalytics';
      case _ipofitcz.CollectionAssignment():
        return 'CollectionAssignment';
      case _iwcvllwy.CollectionRecord():
        return 'CollectionRecord';
      case _i1v8viqg.CollectionRequest():
        return 'CollectionRequest';
      case _ikltdpgt.QuantityVerification():
        return 'QuantityVerification';
      case _i35njtlz.Dispute():
        return 'Dispute';
      case _ibldjz7o.DisputeEvidence():
        return 'DisputeEvidence';
      case _ikyhqrrx.NotificationRecord():
        return 'NotificationRecord';
      case _itn2bexk.Rating():
        return 'Rating';
      case _i7zns5wi.Review():
        return 'Review';
      case _iovsrcvu.Reward():
        return 'Reward';
      case _itxcv3i7.RewardTransaction():
        return 'RewardTransaction';
      case _ie7uut7x.AiPriceEstimate():
        return 'AiPriceEstimate';
      case _i1w1ol64.AiRecommendation():
        return 'AiRecommendation';
      case _i2j37ato.AuthResponse():
        return 'AuthResponse';
      case _iofp1ruf.CollectorProfileDto():
        return 'CollectorProfileDto';
      case _io2u2oww.MarketplaceListingDto():
        return 'MarketplaceListingDto';
      case _ijgk0gby.PickupSummaryDto():
        return 'PickupSummaryDto';
      case _iyy21xme.ProducerAnalytics():
        return 'ProducerAnalytics';
      case _ixv66015.ReLoopException():
        return 'ReLoopException';
      case _ifxx1j4w.TraceCheckpointDto():
        return 'TraceCheckpointDto';
      case _ia828rrb.TraceRecordDto():
        return 'TraceRecordDto';
      case _isr8xjzr.UserPublicDto():
        return 'UserPublicDto';
      case _i2ayza77.Industry():
        return 'Industry';
      case _ihb6fas7.IndustryRequirement():
        return 'IndustryRequirement';
      case _i34xujfw.MaterialPooling():
        return 'MaterialPooling';
      case _imfwsxr2.ResourceMatch():
        return 'ResourceMatch';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _itanw9h7.Material():
        return 'Material';
      case _i0oem7sp.MaterialBatch():
        return 'MaterialBatch';
      case _i8yl353r.MaterialCategory():
        return 'MaterialCategory';
      case _iirhkg3l.MaterialImage():
        return 'MaterialImage';
      case _isf5u1dq.MaterialRequirement():
        return 'MaterialRequirement';
      case _ijwwgnmp.NetworkNode():
        return 'NetworkNode';
      case _ikv8uajs.NetworkRoute():
        return 'NetworkRoute';
      case _ip3a7l1m.RentalListing():
        return 'RentalListing';
      case _i79ruvvy.RentalRequest():
        return 'RentalRequest';
      case _i74fmbyy.RepairRequest():
        return 'RepairRequest';
      case _ie7et56o.RepairService():
        return 'RepairService';
      case _i006hbv2.BatchSplit():
        return 'BatchSplit';
      case _imyaxdk3.MaterialHistory():
        return 'MaterialHistory';
      case _itooyipz.MaterialLifecycle():
        return 'MaterialLifecycle';
      case _iw8xqqii.MaterialTransfer():
        return 'MaterialTransfer';
      case _igpxwsoi.QRTracking():
        return 'QRTracking';
      case _ihikx7h9.CounterOffer():
        return 'CounterOffer';
      case _it89x3nj.Offer():
        return 'Offer';
      case _ipirvw0f.OrderRecord():
        return 'OrderRecord';
      case _ia5sozf5.PaymentRecord():
        return 'PaymentRecord';
      case _ikl97cuv.TransactionRecord():
        return 'TransactionRecord';
      case _iczy18ft.AppUser():
        return 'AppUser';
      case _i0ciu1og.BusinessProfile():
        return 'BusinessProfile';
      case _if1uqcdu.UserProfile():
        return 'UserProfile';
      case _iyk67ys5.UserRoleAssignment():
        return 'UserRoleAssignment';
      case _i75tgrzc.VerificationDocument():
        return 'VerificationDocument';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AdminAction') {
      return deserialize<_ianf0fix.AdminAction>(data['data']);
    }
    if (dataClassName == 'Facility') {
      return deserialize<_i1mfy6ui.Facility>(data['data']);
    }
    if (dataClassName == 'PlatformAnalytics') {
      return deserialize<_insme339.PlatformAnalytics>(data['data']);
    }
    if (dataClassName == 'CollectionAssignment') {
      return deserialize<_ipofitcz.CollectionAssignment>(data['data']);
    }
    if (dataClassName == 'CollectionRecord') {
      return deserialize<_iwcvllwy.CollectionRecord>(data['data']);
    }
    if (dataClassName == 'CollectionRequest') {
      return deserialize<_i1v8viqg.CollectionRequest>(data['data']);
    }
    if (dataClassName == 'QuantityVerification') {
      return deserialize<_ikltdpgt.QuantityVerification>(data['data']);
    }
    if (dataClassName == 'Dispute') {
      return deserialize<_i35njtlz.Dispute>(data['data']);
    }
    if (dataClassName == 'DisputeEvidence') {
      return deserialize<_ibldjz7o.DisputeEvidence>(data['data']);
    }
    if (dataClassName == 'NotificationRecord') {
      return deserialize<_ikyhqrrx.NotificationRecord>(data['data']);
    }
    if (dataClassName == 'Rating') {
      return deserialize<_itn2bexk.Rating>(data['data']);
    }
    if (dataClassName == 'Review') {
      return deserialize<_i7zns5wi.Review>(data['data']);
    }
    if (dataClassName == 'Reward') {
      return deserialize<_iovsrcvu.Reward>(data['data']);
    }
    if (dataClassName == 'RewardTransaction') {
      return deserialize<_itxcv3i7.RewardTransaction>(data['data']);
    }
    if (dataClassName == 'AiPriceEstimate') {
      return deserialize<_ie7uut7x.AiPriceEstimate>(data['data']);
    }
    if (dataClassName == 'AiRecommendation') {
      return deserialize<_i1w1ol64.AiRecommendation>(data['data']);
    }
    if (dataClassName == 'AuthResponse') {
      return deserialize<_i2j37ato.AuthResponse>(data['data']);
    }
    if (dataClassName == 'CollectorProfileDto') {
      return deserialize<_iofp1ruf.CollectorProfileDto>(data['data']);
    }
    if (dataClassName == 'MarketplaceListingDto') {
      return deserialize<_io2u2oww.MarketplaceListingDto>(data['data']);
    }
    if (dataClassName == 'PickupSummaryDto') {
      return deserialize<_ijgk0gby.PickupSummaryDto>(data['data']);
    }
    if (dataClassName == 'ProducerAnalytics') {
      return deserialize<_iyy21xme.ProducerAnalytics>(data['data']);
    }
    if (dataClassName == 'ReLoopException') {
      return deserialize<_ixv66015.ReLoopException>(data['data']);
    }
    if (dataClassName == 'TraceCheckpointDto') {
      return deserialize<_ifxx1j4w.TraceCheckpointDto>(data['data']);
    }
    if (dataClassName == 'TraceRecordDto') {
      return deserialize<_ia828rrb.TraceRecordDto>(data['data']);
    }
    if (dataClassName == 'UserPublicDto') {
      return deserialize<_isr8xjzr.UserPublicDto>(data['data']);
    }
    if (dataClassName == 'Industry') {
      return deserialize<_i2ayza77.Industry>(data['data']);
    }
    if (dataClassName == 'IndustryRequirement') {
      return deserialize<_ihb6fas7.IndustryRequirement>(data['data']);
    }
    if (dataClassName == 'MaterialPooling') {
      return deserialize<_i34xujfw.MaterialPooling>(data['data']);
    }
    if (dataClassName == 'ResourceMatch') {
      return deserialize<_imfwsxr2.ResourceMatch>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'Material') {
      return deserialize<_itanw9h7.Material>(data['data']);
    }
    if (dataClassName == 'MaterialBatch') {
      return deserialize<_i0oem7sp.MaterialBatch>(data['data']);
    }
    if (dataClassName == 'MaterialCategory') {
      return deserialize<_i8yl353r.MaterialCategory>(data['data']);
    }
    if (dataClassName == 'MaterialImage') {
      return deserialize<_iirhkg3l.MaterialImage>(data['data']);
    }
    if (dataClassName == 'MaterialRequirement') {
      return deserialize<_isf5u1dq.MaterialRequirement>(data['data']);
    }
    if (dataClassName == 'NetworkNode') {
      return deserialize<_ijwwgnmp.NetworkNode>(data['data']);
    }
    if (dataClassName == 'NetworkRoute') {
      return deserialize<_ikv8uajs.NetworkRoute>(data['data']);
    }
    if (dataClassName == 'RentalListing') {
      return deserialize<_ip3a7l1m.RentalListing>(data['data']);
    }
    if (dataClassName == 'RentalRequest') {
      return deserialize<_i79ruvvy.RentalRequest>(data['data']);
    }
    if (dataClassName == 'RepairRequest') {
      return deserialize<_i74fmbyy.RepairRequest>(data['data']);
    }
    if (dataClassName == 'RepairService') {
      return deserialize<_ie7et56o.RepairService>(data['data']);
    }
    if (dataClassName == 'BatchSplit') {
      return deserialize<_i006hbv2.BatchSplit>(data['data']);
    }
    if (dataClassName == 'MaterialHistory') {
      return deserialize<_imyaxdk3.MaterialHistory>(data['data']);
    }
    if (dataClassName == 'MaterialLifecycle') {
      return deserialize<_itooyipz.MaterialLifecycle>(data['data']);
    }
    if (dataClassName == 'MaterialTransfer') {
      return deserialize<_iw8xqqii.MaterialTransfer>(data['data']);
    }
    if (dataClassName == 'QRTracking') {
      return deserialize<_igpxwsoi.QRTracking>(data['data']);
    }
    if (dataClassName == 'CounterOffer') {
      return deserialize<_ihikx7h9.CounterOffer>(data['data']);
    }
    if (dataClassName == 'Offer') {
      return deserialize<_it89x3nj.Offer>(data['data']);
    }
    if (dataClassName == 'OrderRecord') {
      return deserialize<_ipirvw0f.OrderRecord>(data['data']);
    }
    if (dataClassName == 'PaymentRecord') {
      return deserialize<_ia5sozf5.PaymentRecord>(data['data']);
    }
    if (dataClassName == 'TransactionRecord') {
      return deserialize<_ikl97cuv.TransactionRecord>(data['data']);
    }
    if (dataClassName == 'AppUser') {
      return deserialize<_iczy18ft.AppUser>(data['data']);
    }
    if (dataClassName == 'BusinessProfile') {
      return deserialize<_i0ciu1og.BusinessProfile>(data['data']);
    }
    if (dataClassName == 'UserProfile') {
      return deserialize<_if1uqcdu.UserProfile>(data['data']);
    }
    if (dataClassName == 'UserRoleAssignment') {
      return deserialize<_iyk67ys5.UserRoleAssignment>(data['data']);
    }
    if (dataClassName == 'VerificationDocument') {
      return deserialize<_i75tgrzc.VerificationDocument>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('reloop', this);
    _iacc.Protocol().registerHostProtocol('reloop', this);
  }

  @override
  String getModuleName() => 'reloop';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
