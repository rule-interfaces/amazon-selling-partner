import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAutomationConfigsResponse: Hashable, Sendable, JSON.Coded {
        @Named("automationConfigurations")
        public var automationConfigurations: [Amazon.SellingPartner.Messaging.AutomationConfiguration]
        public var pagination: Amazon.SellingPartner.Messaging.Pagination?

        public init(automationConfigurations: [Amazon.SellingPartner.Messaging.AutomationConfiguration], pagination: Amazon.SellingPartner.Messaging.Pagination? = nil) {
            self.automationConfigurations = automationConfigurations
            self.pagination = pagination
        }
    }
}
