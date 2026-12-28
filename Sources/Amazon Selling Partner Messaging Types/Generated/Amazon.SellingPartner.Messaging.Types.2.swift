import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarketplaceAutomation: Hashable, Sendable, JSON.Coded {
        @Named("marketplaceId")
        public var marketplaceId: String
        @Named("automationDetails")
        public var automationDetails: Amazon.SellingPartner.Messaging.AutomationDetails
        @Named("triggerConditions")
        public var triggerConditions: Amazon.SellingPartner.Messaging.TriggerConditions

        public init(marketplaceId: String, automationDetails: Amazon.SellingPartner.Messaging.AutomationDetails, triggerConditions: Amazon.SellingPartner.Messaging.TriggerConditions) {
            self.marketplaceId = marketplaceId
            self.automationDetails = automationDetails
            self.triggerConditions = triggerConditions
        }
    }
}
