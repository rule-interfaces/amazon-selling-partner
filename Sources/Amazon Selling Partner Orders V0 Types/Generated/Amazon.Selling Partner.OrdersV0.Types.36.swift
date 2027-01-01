import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomatedShippingSettings: Hashable, Sendable, JSON.Coded {
        @Named("HasAutomatedShippingSettings")
        public var hasAutomatedShippingSettings: Bool?
        @Named("AutomatedCarrier")
        public var automatedCarrier: String?
        @Named("AutomatedShipMethod")
        public var automatedShipMethod: String?

        public init(hasAutomatedShippingSettings: Bool? = nil, automatedCarrier: String? = nil, automatedShipMethod: String? = nil) {
            self.hasAutomatedShippingSettings = hasAutomatedShippingSettings
            self.automatedCarrier = automatedCarrier
            self.automatedShipMethod = automatedShipMethod
        }
    }
}
