import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransitTimeInput: Hashable, Sendable, JSON.Coded {
        public var details: Amazon.SellingPartner.Orders.TransitTimeInputDetails?
        @Named("dataSource")
        public var dataSource: String?

        public init(details: Amazon.SellingPartner.Orders.TransitTimeInputDetails? = nil, dataSource: String? = nil) {
            self.details = details
            self.dataSource = dataSource
        }
    }
}
