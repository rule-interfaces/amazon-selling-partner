import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PurchaseLabelsResult: Hashable, Sendable, JSON.Coded {
        @Named("shipmentId")
        public var shipmentId: String
        @Named("acceptedRate")
        public var acceptedRate: Amazon.`Selling Partner`.Shipping.AcceptedRate
        @Named("labelResults")
        public var labelResults: [Amazon.`Selling Partner`.Shipping.LabelResult]
        @Named("clientReferenceId")
        public var clientReferenceId: String?

        public init(shipmentId: String, acceptedRate: Amazon.`Selling Partner`.Shipping.AcceptedRate, labelResults: [Amazon.`Selling Partner`.Shipping.LabelResult], clientReferenceId: String? = nil) {
            self.shipmentId = shipmentId
            self.acceptedRate = acceptedRate
            self.labelResults = labelResults
            self.clientReferenceId = clientReferenceId
        }
    }
}
