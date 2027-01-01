public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ListingsItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemImage: Hashable, Sendable, JSON.Coded {
        public var link: String
        public var height: Int64
        public var width: Int64

        public init(link: String, height: Int64, width: Int64) {
            self.link = link
            self.height = height
            self.width = width
        }
    }
}
