public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FulfillmentShipmentPackage: Hashable, Sendable, JSON.Coded {
        @Named("packageNumber")
        public var packageNumber: Int32
        @Named("carrierCode")
        public var carrierCode: String
        @Named("trackingNumber")
        public var trackingNumber: String?
        @Named("amazonFulfillmentTrackingNumber")
        public var amazonFulfillmentTrackingNumber: String?
        @Named("estimatedArrivalDate")
        public var estimatedArrivalDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lockerDetails")
        public var lockerDetails: Amazon.`Selling Partner`.FulfillmentOutboundV2020.LockerDetails?
        @Named("deliveryInformation")
        public var deliveryInformation: Amazon.`Selling Partner`.FulfillmentOutboundV2020.DeliveryInformation?

        public init(
            packageNumber: Int32,
            carrierCode: String,
            trackingNumber: String? = nil,
            amazonFulfillmentTrackingNumber: String? = nil,
            estimatedArrivalDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lockerDetails: Amazon.`Selling Partner`.FulfillmentOutboundV2020.LockerDetails? = nil,
            deliveryInformation: Amazon.`Selling Partner`.FulfillmentOutboundV2020.DeliveryInformation? = nil
        ) {
            self.packageNumber = packageNumber
            self.carrierCode = carrierCode
            self.trackingNumber = trackingNumber
            self.amazonFulfillmentTrackingNumber = amazonFulfillmentTrackingNumber
            self.estimatedArrivalDate = estimatedArrivalDate
            self.lockerDetails = lockerDetails
            self.deliveryInformation = deliveryInformation
        }
    }
}
