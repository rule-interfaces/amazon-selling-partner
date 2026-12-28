import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInboundV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetShipmentsResult: Hashable, Sendable, JSON.Coded {
        @Named("ShipmentData")
        public var shipmentData: [Amazon.SellingPartner.FulfillmentInboundV0.InboundShipmentInfo]?
        @Named("NextToken")
        public var nextToken: String?

        public init(shipmentData: [Amazon.SellingPartner.FulfillmentInboundV0.InboundShipmentInfo]? = nil, nextToken: String? = nil) {
            self.shipmentData = shipmentData
            self.nextToken = nextToken
        }
    }
}
