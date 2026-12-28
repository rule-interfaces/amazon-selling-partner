public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentSandboxData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestCaseData: Hashable, Sendable, JSON.Coded {
        public var scenarios: [Amazon.SellingPartner.VendorDirectFulfillmentSandboxData.Scenario]?

        public init(scenarios: [Amazon.SellingPartner.VendorDirectFulfillmentSandboxData.Scenario]? = nil) {
            self.scenarios = scenarios
        }
    }
}
