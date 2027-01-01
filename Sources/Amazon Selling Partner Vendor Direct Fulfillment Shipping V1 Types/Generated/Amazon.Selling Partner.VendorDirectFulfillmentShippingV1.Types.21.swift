public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1 {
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
        public var statusLocationAddress: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Address
        @Named("shipmentSchedule")
        public var shipmentSchedule: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.StatusUpdateDetails.ShipmentSchedule?

        public init(
            trackingNumber: String,
            statusCode: String,
            reasonCode: String,
            statusDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            statusLocationAddress: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Address,
            shipmentSchedule: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.StatusUpdateDetails.ShipmentSchedule? = nil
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

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.StatusUpdateDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentSchedule: Hashable, Sendable, JSON.Coded {
        @Named("estimatedDeliveryDateTime")
        public var estimatedDeliveryDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("apptWindowStartDateTime")
        public var apptWindowStartDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("apptWindowEndDateTime")
        public var apptWindowEndDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            estimatedDeliveryDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            apptWindowStartDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            apptWindowEndDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.estimatedDeliveryDateTime = estimatedDeliveryDateTime
            self.apptWindowStartDateTime = apptWindowStartDateTime
            self.apptWindowEndDateTime = apptWindowEndDateTime
        }
    }
}
