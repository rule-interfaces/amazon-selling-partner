import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemInternationalShipping: Hashable, Sendable, JSON.Coded {
        @Named("iossNumber")
        public var iossNumber: String?

        public init(iossNumber: String? = nil) {
            self.iossNumber = iossNumber
        }
    }
}
