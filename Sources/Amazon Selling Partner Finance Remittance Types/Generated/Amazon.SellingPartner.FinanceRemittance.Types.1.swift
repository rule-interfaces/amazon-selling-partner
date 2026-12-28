import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FinanceRemittance {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRemittancesResponse: Hashable, Sendable, JSON.Coded {
        public var remittances: [Amazon.SellingPartner.FinanceRemittance.RemittanceHeader]?
        @Named("nextToken")
        public var nextToken: String?
        @Named("numOfRecords")
        public var numOfRecords: Int32?

        public init(remittances: [Amazon.SellingPartner.FinanceRemittance.RemittanceHeader]? = nil, nextToken: String? = nil, numOfRecords: Int32? = nil) {
            self.remittances = remittances
            self.nextToken = nextToken
            self.numOfRecords = numOfRecords
        }
    }
}
