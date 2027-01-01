public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FBAInventory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInventorySummariesResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.FBAInventory.GetInventorySummariesResult?
        public var pagination: Amazon.`Selling Partner`.FBAInventory.Pagination?
        public var errors: [Amazon.`Selling Partner`.FBAInventory.Error]?

        public init(
            payload: Amazon.`Selling Partner`.FBAInventory.GetInventorySummariesResult? = nil,
            pagination: Amazon.`Selling Partner`.FBAInventory.Pagination? = nil,
            errors: [Amazon.`Selling Partner`.FBAInventory.Error]? = nil
        ) {
            self.payload = payload
            self.pagination = pagination
            self.errors = errors
        }
    }
}
