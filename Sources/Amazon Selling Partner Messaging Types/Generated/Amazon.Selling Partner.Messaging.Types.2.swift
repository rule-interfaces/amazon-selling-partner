import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarketplaceAutomation: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("automationDetails")
        public var automationDetails: Amazon.`Selling Partner`.Messaging.AutomationDetails
        @Named("triggerConditions")
        public var triggerConditions: Amazon.`Selling Partner`.Messaging.TriggerConditions

        public init(marketplaceId: String, automationDetails: Amazon.`Selling Partner`.Messaging.AutomationDetails, triggerConditions: Amazon.`Selling Partner`.Messaging.TriggerConditions) {
            self.marketplaceId = marketplaceId
            self.automationDetails = automationDetails
            self.triggerConditions = triggerConditions
        }
    }
}
