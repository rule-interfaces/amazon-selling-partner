import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowseNodeTrendMetrics: Hashable, Sendable, JSON.Coded {
        @Named("occurrencePercentage")
        public var occurrencePercentage: Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeOccurrence

        public init(occurrencePercentage: Amazon.`Selling Partner`.CustomerFeedback.BrowseNodeOccurrence) {
            self.occurrencePercentage = occurrencePercentage
        }
    }
}
