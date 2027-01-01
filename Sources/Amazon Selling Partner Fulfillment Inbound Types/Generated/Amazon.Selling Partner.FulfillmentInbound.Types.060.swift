public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlacementOption: Hashable, Sendable, JSON.Coded {
        public var discounts: [Amazon.`Selling Partner`.FulfillmentInbound.Incentive]
        public var fees: [Amazon.`Selling Partner`.FulfillmentInbound.Incentive]
        @Named("placementOptionId")
        public var placementOptionId: String
        @Named("shipmentIds")
        public var shipmentIds: [String]
        public var status: String
        public var expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            discounts: [Amazon.`Selling Partner`.FulfillmentInbound.Incentive],
            fees: [Amazon.`Selling Partner`.FulfillmentInbound.Incentive],
            placementOptionId: String,
            shipmentIds: [String],
            status: String,
            expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.discounts = discounts
            self.fees = fees
            self.placementOptionId = placementOptionId
            self.shipmentIds = shipmentIds
            self.status = status
            self.expiration = expiration
        }
    }
}
