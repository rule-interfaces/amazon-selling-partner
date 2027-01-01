public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestCaseData: Hashable, Sendable, JSON.Coded {
        public var scenarios: [Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.Scenario]?

        public init(scenarios: [Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.Scenario]? = nil) {
            self.scenarios = scenarios
        }
    }
}
