import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InboundPreferences: Hashable, Sendable, JSON.Coded {
        @Named("destinationRegion")
        public var destinationRegion: String?

        public init(destinationRegion: String? = nil) {
            self.destinationRegion = destinationRegion
        }
    }
}
