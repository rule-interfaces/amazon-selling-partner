import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PurchaseShipmentResult: Hashable, Sendable, JSON.Coded {
        @Named("shipmentId")
        public var shipmentId: String
        @Named("serviceRate")
        public var serviceRate: Amazon.SellingPartner.Shipping.ServiceRate
        @Named("labelResults")
        public var labelResults: [Amazon.SellingPartner.Shipping.LabelResult]

        public init(shipmentId: String, serviceRate: Amazon.SellingPartner.Shipping.ServiceRate, labelResults: [Amazon.SellingPartner.Shipping.LabelResult]) {
            self.shipmentId = shipmentId
            self.serviceRate = serviceRate
            self.labelResults = labelResults
        }
    }
}
