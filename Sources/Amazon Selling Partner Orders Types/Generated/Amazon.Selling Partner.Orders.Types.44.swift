import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransitTimeInput: Hashable, Sendable, JSON.Coded {
        public var details: Amazon.`Selling Partner`.Orders.TransitTimeInputDetails?
        @Named("dataSource")
        public var dataSource: String?

        public init(details: Amazon.`Selling Partner`.Orders.TransitTimeInputDetails? = nil, dataSource: String? = nil) {
            self.details = details
            self.dataSource = dataSource
        }
    }
}
