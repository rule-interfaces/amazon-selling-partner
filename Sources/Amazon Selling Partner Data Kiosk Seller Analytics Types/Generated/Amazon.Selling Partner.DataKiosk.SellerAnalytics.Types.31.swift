public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.DataKiosk.SellerAnalytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TypeRights: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var require: [String]

        public init(type: String, require: [String]) {
            self.type = type
            self.require = require
        }
    }
}
