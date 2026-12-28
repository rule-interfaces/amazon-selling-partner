import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Sellers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrimaryContact: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var address: Amazon.SellingPartner.Sellers.Address
        @Named("nonLatinName")
        public var nonLatinName: String?

        public init(name: String, address: Amazon.SellingPartner.Sellers.Address, nonLatinName: String? = nil) {
            self.name = name
            self.address = address
            self.nonLatinName = nonLatinName
        }
    }
}
