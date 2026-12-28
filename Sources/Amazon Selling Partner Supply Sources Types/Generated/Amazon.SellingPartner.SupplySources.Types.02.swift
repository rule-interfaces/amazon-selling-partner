import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.SupplySources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSupplySourcesResponse: Hashable, Sendable, JSON.Coded {
        @Named("supplySources")
        public var supplySources: [Amazon.SellingPartner.SupplySources.GetSupplySourcesResponse.SupplySources]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(supplySources: [Amazon.SellingPartner.SupplySources.GetSupplySourcesResponse.SupplySources]? = nil, nextPageToken: String? = nil) {
            self.supplySources = supplySources
            self.nextPageToken = nextPageToken
        }
    }
}

extension Amazon.SellingPartner.SupplySources.GetSupplySourcesResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SupplySources: Hashable, Sendable, JSON.Coded {
        public var alias: String?
        @Named("supplySourceId")
        public var supplySourceId: String?
        @Named("supplySourceCode")
        public var supplySourceCode: String?
        public var address: Amazon.SellingPartner.SupplySources.Address?

        public init(alias: String? = nil, supplySourceId: String? = nil, supplySourceCode: String? = nil, address: Amazon.SellingPartner.SupplySources.Address? = nil) {
            self.alias = alias
            self.supplySourceId = supplySourceId
            self.supplySourceCode = supplySourceCode
            self.address = address
        }
    }
}
