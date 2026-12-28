public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardTextPairBlock: Hashable, Sendable, JSON.Coded {
        public var label: Amazon.SellingPartner.APlusContent.TextComponent?
        public var description: Amazon.SellingPartner.APlusContent.TextComponent?

        public init(label: Amazon.SellingPartner.APlusContent.TextComponent? = nil, description: Amazon.SellingPartner.APlusContent.TextComponent? = nil) {
            self.label = label
            self.description = description
        }
    }
}
