public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.APlusContent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlainTextItem: Hashable, Sendable, JSON.Coded {
        public var position: Int64
        public var value: String

        public init(position: Int64, value: String) {
            self.position = position
            self.value = value
        }
    }
}
