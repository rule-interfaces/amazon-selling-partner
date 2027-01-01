import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TechSpec: Hashable, Sendable, JSON.Coded {
        @Named("specKey")
        public var specKey: Amazon.`Selling Partner`.APlusContent.TextComponent
        @Named("specValue")
        public var specValue: Amazon.`Selling Partner`.APlusContent.TextComponent

        public init(specKey: Amazon.`Selling Partner`.APlusContent.TextComponent, specValue: Amazon.`Selling Partner`.APlusContent.TextComponent) {
            self.specKey = specKey
            self.specValue = specValue
        }
    }
}
