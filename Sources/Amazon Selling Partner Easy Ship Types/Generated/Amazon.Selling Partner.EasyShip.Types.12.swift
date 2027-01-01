import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.EasyShip {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Item: Hashable, Sendable, JSON.Coded {
        @Named("orderItemId")
        public var orderItemId: String?
        @Named("orderItemSerialNumbers")
        public var orderItemSerialNumbers: [String]?

        public init(orderItemId: String? = nil, orderItemSerialNumbers: [String]? = nil) {
            self.orderItemId = orderItemId
            self.orderItemSerialNumbers = orderItemSerialNumbers
        }
    }
}
