import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PurchaseShipmentResult: Hashable, Sendable, JSON.Coded {
        @Named("shipmentId")
        public var shipmentId: String
        @Named("serviceRate")
        public var serviceRate: Amazon.`Selling Partner`.Shipping.ServiceRate
        @Named("labelResults")
        public var labelResults: [Amazon.`Selling Partner`.Shipping.LabelResult]

        public init(shipmentId: String, serviceRate: Amazon.`Selling Partner`.Shipping.ServiceRate, labelResults: [Amazon.`Selling Partner`.Shipping.LabelResult]) {
            self.shipmentId = shipmentId
            self.serviceRate = serviceRate
            self.labelResults = labelResults
        }
    }
}
