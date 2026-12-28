import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PackingOptionSummary: Hashable, Sendable, JSON.Coded {
        @Named("packingOptionId")
        public var packingOptionId: String
        public var status: String

        public init(packingOptionId: String, status: String) {
            self.packingOptionId = packingOptionId
            self.status = status
        }
    }
}
