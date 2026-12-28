import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Finances {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Item: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("relatedIdentifiers")
        public var relatedIdentifiers: [Amazon.SellingPartner.Finances.ItemRelatedIdentifier]?
        @Named("totalAmount")
        public var totalAmount: Amazon.SellingPartner.Finances.Currency?
        public var breakdowns: [Amazon.SellingPartner.Finances.Breakdown]?
        public var contexts: [Amazon.SellingPartner.Finances.Context]?

        public init(
            description: String? = nil,
            relatedIdentifiers: [Amazon.SellingPartner.Finances.ItemRelatedIdentifier]? = nil,
            totalAmount: Amazon.SellingPartner.Finances.Currency? = nil,
            breakdowns: [Amazon.SellingPartner.Finances.Breakdown]? = nil,
            contexts: [Amazon.SellingPartner.Finances.Context]? = nil
        ) {
            self.description = description
            self.relatedIdentifiers = relatedIdentifiers
            self.totalAmount = totalAmount
            self.breakdowns = breakdowns
            self.contexts = contexts
        }
    }
}
