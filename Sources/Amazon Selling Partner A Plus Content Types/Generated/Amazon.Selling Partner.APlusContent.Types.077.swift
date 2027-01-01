public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StandardTextPairBlock: Hashable, Sendable, JSON.Coded {
        public var label: Amazon.`Selling Partner`.APlusContent.TextComponent?
        public var description: Amazon.`Selling Partner`.APlusContent.TextComponent?

        public init(label: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil, description: Amazon.`Selling Partner`.APlusContent.TextComponent? = nil) {
            self.label = label
            self.description = description
        }
    }
}
