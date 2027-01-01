import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Support {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneContent: Hashable, Sendable, JSON.Coded {
        @Named("callNotes")
        public var callNotes: String?

        public init(callNotes: String? = nil) {
            self.callNotes = callNotes
        }
    }
}
