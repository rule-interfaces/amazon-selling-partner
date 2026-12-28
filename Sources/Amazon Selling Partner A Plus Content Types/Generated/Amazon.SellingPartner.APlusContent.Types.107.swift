import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TechSpec: Hashable, Sendable, JSON.Coded {
        @Named("specKey")
        public var specKey: Amazon.SellingPartner.APlusContent.TextComponent
        @Named("specValue")
        public var specValue: Amazon.SellingPartner.APlusContent.TextComponent

        public init(specKey: Amazon.SellingPartner.APlusContent.TextComponent, specValue: Amazon.SellingPartner.APlusContent.TextComponent) {
            self.specKey = specKey
            self.specValue = specValue
        }
    }
}
