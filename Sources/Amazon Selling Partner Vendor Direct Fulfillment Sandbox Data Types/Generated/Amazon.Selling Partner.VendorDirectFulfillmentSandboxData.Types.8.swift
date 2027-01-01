import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestOrder: Hashable, Sendable, JSON.Coded {
        @Named("orderId")
        public var orderId: String

        public init(orderId: String) {
            self.orderId = orderId
        }
    }
}
