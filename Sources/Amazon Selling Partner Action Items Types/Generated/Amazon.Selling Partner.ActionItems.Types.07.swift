import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ActionItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchRefinementValue: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String
        public var count: Int64
        public var value: String

        public init(displayName: String, count: Int64, value: String) {
            self.displayName = displayName
            self.count = count
            self.value = value
        }
    }
}
