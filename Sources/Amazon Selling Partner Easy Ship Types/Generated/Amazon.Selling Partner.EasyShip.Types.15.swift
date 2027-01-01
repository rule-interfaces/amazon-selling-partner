import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.EasyShip {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RejectedOrder: Hashable, Sendable, JSON.Coded {
        @Named("amazonOrderId")
        public var amazonOrderId: String
        public var error: Amazon.`Selling Partner`.EasyShip.Error?

        public init(amazonOrderId: String, error: Amazon.`Selling Partner`.EasyShip.Error? = nil) {
            self.amazonOrderId = amazonOrderId
            self.error = error
        }
    }
}
