public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.SupplySources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorList: Hashable, Sendable, JSON.Coded {
        public var errors: [Amazon.`Selling Partner`.SupplySources.Error]

        public init(errors: [Amazon.`Selling Partner`.SupplySources.Error]) {
            self.errors = errors
        }
    }
}
