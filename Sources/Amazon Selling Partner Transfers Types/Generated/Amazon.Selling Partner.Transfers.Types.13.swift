public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpiryDate: Hashable, Sendable, JSON.Coded {
        public var month: String?
        public var year: String?

        public init(month: String? = nil, year: String? = nil) {
            self.month = month
            self.year = year
        }
    }
}
