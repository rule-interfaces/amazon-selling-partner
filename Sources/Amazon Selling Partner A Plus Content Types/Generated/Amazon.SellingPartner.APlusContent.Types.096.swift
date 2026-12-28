public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextItem: Hashable, Sendable, JSON.Coded {
        public var position: Int64
        public var text: Amazon.SellingPartner.APlusContent.TextComponent

        public init(position: Int64, text: Amazon.SellingPartner.APlusContent.TextComponent) {
            self.position = position
            self.text = text
        }
    }
}
