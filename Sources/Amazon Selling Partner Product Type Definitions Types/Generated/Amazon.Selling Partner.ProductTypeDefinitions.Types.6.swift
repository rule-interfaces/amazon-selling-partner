import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductTypeDefinitions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductTypeVersion: Hashable, Sendable, JSON.Coded {
        public var version: String
        public var latest: Bool
        @Named("releaseCandidate")
        public var releaseCandidate: Bool?

        public init(version: String, latest: Bool, releaseCandidate: Bool? = nil) {
            self.version = version
            self.latest = latest
            self.releaseCandidate = releaseCandidate
        }
    }
}
