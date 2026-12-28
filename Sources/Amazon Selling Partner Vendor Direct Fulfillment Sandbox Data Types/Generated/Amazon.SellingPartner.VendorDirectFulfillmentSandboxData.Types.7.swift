import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentSandboxData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Scenario: Hashable, Sendable, JSON.Coded {
        @Named("scenarioId")
        public var scenarioId: String
        public var orders: [Amazon.SellingPartner.VendorDirectFulfillmentSandboxData.TestOrder]

        public init(scenarioId: String, orders: [Amazon.SellingPartner.VendorDirectFulfillmentSandboxData.TestOrder]) {
            self.scenarioId = scenarioId
            self.orders = orders
        }
    }
}
