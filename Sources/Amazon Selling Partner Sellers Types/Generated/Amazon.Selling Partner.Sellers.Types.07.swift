import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Sellers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Participation: Hashable, Sendable, JSON.Coded {
        @Named("isParticipating")
        public var isParticipating: Bool
        @Named("hasSuspendedListings")
        public var hasSuspendedListings: Bool

        public init(isParticipating: Bool, hasSuspendedListings: Bool) {
            self.isParticipating = isParticipating
            self.hasSuspendedListings = hasSuspendedListings
        }
    }
}
