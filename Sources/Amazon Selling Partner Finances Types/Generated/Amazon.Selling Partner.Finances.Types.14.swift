import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Finances {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Item: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("relatedIdentifiers")
        public var relatedIdentifiers: [Amazon.`Selling Partner`.Finances.ItemRelatedIdentifier]?
        @Named("totalAmount")
        public var totalAmount: Amazon.`Selling Partner`.Finances.Currency?
        public var breakdowns: [Amazon.`Selling Partner`.Finances.Breakdown]?
        public var contexts: [Amazon.`Selling Partner`.Finances.Context]?

        public init(
            description: String? = nil,
            relatedIdentifiers: [Amazon.`Selling Partner`.Finances.ItemRelatedIdentifier]? = nil,
            totalAmount: Amazon.`Selling Partner`.Finances.Currency? = nil,
            breakdowns: [Amazon.`Selling Partner`.Finances.Breakdown]? = nil,
            contexts: [Amazon.`Selling Partner`.Finances.Context]? = nil
        ) {
            self.description = description
            self.relatedIdentifiers = relatedIdentifiers
            self.totalAmount = totalAmount
            self.breakdowns = breakdowns
            self.contexts = contexts
        }
    }
}
