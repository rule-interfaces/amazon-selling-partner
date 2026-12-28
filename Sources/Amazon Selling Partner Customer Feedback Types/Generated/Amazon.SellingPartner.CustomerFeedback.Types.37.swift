import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowseNodeReviewTrendMetrics: Hashable, Sendable, JSON.Coded {
        @Named("occurrencePercentage")
        public var occurrencePercentage: Amazon.SellingPartner.CustomerFeedback.BrowseNodeAllOccurrence

        public init(occurrencePercentage: Amazon.SellingPartner.CustomerFeedback.BrowseNodeAllOccurrence) {
            self.occurrencePercentage = occurrencePercentage
        }
    }
}
