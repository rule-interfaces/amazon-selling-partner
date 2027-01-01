import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Buyer: Hashable, Sendable, JSON.Coded {
        @Named("buyerId")
        public var buyerId: String?
        public var name: String?
        public var phone: String?
        @Named("isPrimeMember")
        public var isPrimeMember: Bool?

        public init(buyerId: String? = nil, name: String? = nil, phone: String? = nil, isPrimeMember: Bool? = nil) {
            self.buyerId = buyerId
            self.name = name
            self.phone = phone
            self.isPrimeMember = isPrimeMember
        }
    }
}
