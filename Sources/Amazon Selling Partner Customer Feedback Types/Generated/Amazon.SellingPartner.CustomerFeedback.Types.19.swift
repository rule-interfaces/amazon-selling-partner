import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowseNodeTrendMetrics: Hashable, Sendable, JSON.Coded {
        @Named("occurrencePercentage")
        public var occurrencePercentage: Amazon.SellingPartner.CustomerFeedback.BrowseNodeOccurrence

        public init(occurrencePercentage: Amazon.SellingPartner.CustomerFeedback.BrowseNodeOccurrence) {
            self.occurrencePercentage = occurrencePercentage
        }
    }
}
