public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Notifications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SqsResource: Hashable, Sendable, JSON.Coded {
        public var arn: String

        public init(arn: String) {
            self.arn = arn
        }
    }
}
