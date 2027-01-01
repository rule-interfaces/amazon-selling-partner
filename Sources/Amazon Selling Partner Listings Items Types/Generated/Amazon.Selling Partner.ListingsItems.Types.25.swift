public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ListingsItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemVariationTheme: Hashable, Sendable, JSON.Coded {
        public var attributes: [String]
        public var theme: String

        public init(attributes: [String], theme: String) {
            self.attributes = attributes
            self.theme = theme
        }
    }
}
