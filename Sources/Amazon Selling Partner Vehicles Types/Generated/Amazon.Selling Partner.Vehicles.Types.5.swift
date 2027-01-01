public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Vehicles {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonthAndYear: Hashable, Sendable, JSON.Coded {
        public var year: Int64?
        public var month: Int64?

        public init(year: Int64? = nil, month: Int64? = nil) {
            self.year = year
            self.month = month
        }
    }
}
