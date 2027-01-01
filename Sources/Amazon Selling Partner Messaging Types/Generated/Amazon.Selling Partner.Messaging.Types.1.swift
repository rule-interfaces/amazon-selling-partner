import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAutomationConfigsResponse: Hashable, Sendable, JSON.Coded {
        @Named("automationConfigurations")
        public var automationConfigurations: [Amazon.`Selling Partner`.Messaging.AutomationConfiguration]
        public var pagination: Amazon.`Selling Partner`.Messaging.Pagination?

        public init(automationConfigurations: [Amazon.`Selling Partner`.Messaging.AutomationConfiguration], pagination: Amazon.`Selling Partner`.Messaging.Pagination? = nil) {
            self.automationConfigurations = automationConfigurations
            self.pagination = pagination
        }
    }
}
