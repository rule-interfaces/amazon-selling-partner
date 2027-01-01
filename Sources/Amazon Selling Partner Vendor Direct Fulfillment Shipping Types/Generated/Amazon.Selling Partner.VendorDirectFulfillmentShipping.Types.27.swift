public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShipping {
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
