import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PurchaseLabelsResult: Hashable, Sendable, JSON.Coded {
        @Named("shipmentId")
        public var shipmentId: String
        @Named("acceptedRate")
        public var acceptedRate: Amazon.SellingPartner.Shipping.AcceptedRate
        @Named("labelResults")
        public var labelResults: [Amazon.SellingPartner.Shipping.LabelResult]
        @Named("clientReferenceId")
        public var clientReferenceId: String?

        public init(shipmentId: String, acceptedRate: Amazon.SellingPartner.Shipping.AcceptedRate, labelResults: [Amazon.SellingPartner.Shipping.LabelResult], clientReferenceId: String? = nil) {
            self.shipmentId = shipmentId
            self.acceptedRate = acceptedRate
            self.labelResults = labelResults
            self.clientReferenceId = clientReferenceId
        }
    }
}
