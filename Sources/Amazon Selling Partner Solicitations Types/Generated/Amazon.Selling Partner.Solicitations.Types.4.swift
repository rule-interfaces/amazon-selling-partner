public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Solicitations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkObject: Hashable, Sendable, JSON.Coded {
        public var href: String
        public var name: String?

        public init(href: String, name: String? = nil) {
            self.href = href
            self.name = name
        }
    }
}
