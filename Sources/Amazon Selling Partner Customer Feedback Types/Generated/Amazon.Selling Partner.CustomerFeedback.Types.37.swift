import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowseNodeReviewTrendMetrics: Hashable, Sendable, JSON.Coded {
        @Named("occurrencePercentage")
        public var occurrencePercentage: Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeAllOccurrence

        public init(occurrencePercentage: Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeAllOccurrence) {
            self.occurrencePercentage = occurrencePercentage
        }
    }
}
