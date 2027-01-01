import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentSummary: Hashable, Sendable, JSON.Coded {
        @Named("shipmentId")
        public var shipmentId: String
        public var status: String

        public init(shipmentId: String, status: String) {
            self.shipmentId = shipmentId
            self.status = status
        }
    }
}
