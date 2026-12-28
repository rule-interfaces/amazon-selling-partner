import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.EasyShip {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RejectedOrder: Hashable, Sendable, JSON.Coded {
        @Named("amazonOrderId")
        public var amazonOrderId: String
        public var error: Amazon.SellingPartner.EasyShip.Error?

        public init(amazonOrderId: String, error: Amazon.SellingPartner.EasyShip.Error? = nil) {
            self.amazonOrderId = amazonOrderId
            self.error = error
        }
    }
}
