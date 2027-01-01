public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusUpdateDetails: Hashable, Sendable, JSON.Coded {
        @Named("trackingNumber")
        public var trackingNumber: String
        @Named("statusCode")
        public var statusCode: String
        @Named("reasonCode")
        public var reasonCode: String
        @Named("statusDateTime")
        public var statusDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("statusLocationAddress")
        public var statusLocationAddress: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Address
        @Named("shipmentSchedule")
        public var shipmentSchedule: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.ShipmentSchedule?

        public init(
            trackingNumber: String,
            statusCode: String,
            reasonCode: String,
            statusDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            statusLocationAddress: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Address,
            shipmentSchedule: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.ShipmentSchedule? = nil
        ) {
            self.trackingNumber = trackingNumber
            self.statusCode = statusCode
            self.reasonCode = reasonCode
            self.statusDateTime = statusDateTime
            self.statusLocationAddress = statusLocationAddress
            self.shipmentSchedule = shipmentSchedule
        }
    }
}
