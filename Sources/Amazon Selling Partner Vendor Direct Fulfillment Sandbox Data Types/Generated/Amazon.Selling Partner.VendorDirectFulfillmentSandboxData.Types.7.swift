import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Scenario: Hashable, Sendable, JSON.Coded {
        @Named("scenarioId")
        public var scenarioId: String
        public var orders: [Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.TestOrder]

        public init(scenarioId: String, orders: [Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.TestOrder]) {
            self.scenarioId = scenarioId
            self.orders = orders
        }
    }
}
