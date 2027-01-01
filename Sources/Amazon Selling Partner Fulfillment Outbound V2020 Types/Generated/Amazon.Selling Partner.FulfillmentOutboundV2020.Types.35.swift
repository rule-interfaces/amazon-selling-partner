import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Amount: Hashable, Sendable, JSON.Coded {
        @Named("unitOfMeasure")
        public var unitOfMeasure: String
        public var value: String

        public init(unitOfMeasure: String, value: String) {
            self.unitOfMeasure = unitOfMeasure
            self.value = value
        }
    }
}
