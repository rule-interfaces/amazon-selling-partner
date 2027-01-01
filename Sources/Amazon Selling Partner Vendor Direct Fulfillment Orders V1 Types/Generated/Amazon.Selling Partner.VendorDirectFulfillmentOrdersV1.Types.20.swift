public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentDates: Hashable, Sendable, JSON.Coded {
        @Named("requiredShipDate")
        public var requiredShipDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("promisedDeliveryDate")
        public var promisedDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(requiredShipDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, promisedDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.requiredShipDate = requiredShipDate
            self.promisedDeliveryDate = promisedDeliveryDate
        }
    }
}
