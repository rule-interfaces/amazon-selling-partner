import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Sellers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrimaryContact: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var address: Amazon.`Selling Partner`.Sellers.Address
        @Named("nonLatinName")
        public var nonLatinName: String?

        public init(name: String, address: Amazon.`Selling Partner`.Sellers.Address, nonLatinName: String? = nil) {
            self.name = name
            self.address = address
            self.nonLatinName = nonLatinName
        }
    }
}
