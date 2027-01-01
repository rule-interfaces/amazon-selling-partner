public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Package: Hashable, Sendable, JSON.Coded {
        @Named("packageId")
        public var packageId: String
        @Named("deliveryTime")
        public var deliveryTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: String?
        public var tracking: Amazon.`Selling Partner`.FulfillmentOutbound.Tracking?
        @Named("shipmentItemIds")
        public var shipmentItemIds: [String]?

        public init(
            packageId: String,
            deliveryTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: String? = nil,
            tracking: Amazon.`Selling Partner`.FulfillmentOutbound.Tracking? = nil,
            shipmentItemIds: [String]? = nil
        ) {
            self.packageId = packageId
            self.deliveryTime = deliveryTime
            self.status = status
            self.tracking = tracking
            self.shipmentItemIds = shipmentItemIds
        }
    }
}
