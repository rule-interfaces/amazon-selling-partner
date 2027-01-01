public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextItem: Hashable, Sendable, JSON.Coded {
        public var position: Int64
        public var text: Amazon.`Selling Partner`.APlusContent.TextComponent

        public init(position: Int64, text: Amazon.`Selling Partner`.APlusContent.TextComponent) {
            self.position = position
            self.text = text
        }
    }
}
