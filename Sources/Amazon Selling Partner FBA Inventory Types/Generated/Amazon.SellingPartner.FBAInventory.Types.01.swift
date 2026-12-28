public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FBAInventory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInventorySummariesResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.SellingPartner.FBAInventory.GetInventorySummariesResult?
        public var pagination: Amazon.SellingPartner.FBAInventory.Pagination?
        public var errors: [Amazon.SellingPartner.FBAInventory.Error]?

        public init(
            payload: Amazon.SellingPartner.FBAInventory.GetInventorySummariesResult? = nil,
            pagination: Amazon.SellingPartner.FBAInventory.Pagination? = nil,
            errors: [Amazon.SellingPartner.FBAInventory.Error]? = nil
        ) {
            self.payload = payload
            self.pagination = pagination
            self.errors = errors
        }
    }
}
