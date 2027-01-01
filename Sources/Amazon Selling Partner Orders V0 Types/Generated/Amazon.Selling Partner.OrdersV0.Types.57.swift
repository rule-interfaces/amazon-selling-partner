import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExceptionDates: Hashable, Sendable, JSON.Coded {
        @Named("ExceptionDate")
        public var exceptionDate: String?
        @Named("IsOpen")
        public var isOpen: Bool?
        @Named("OpenIntervals")
        public var openIntervals: [Amazon.`Selling Partner`.OrdersV0.OpenInterval]?

        public init(exceptionDate: String? = nil, isOpen: Bool? = nil, openIntervals: [Amazon.`Selling Partner`.OrdersV0.OpenInterval]? = nil) {
            self.exceptionDate = exceptionDate
            self.isOpen = isOpen
            self.openIntervals = openIntervals
        }
    }
}
