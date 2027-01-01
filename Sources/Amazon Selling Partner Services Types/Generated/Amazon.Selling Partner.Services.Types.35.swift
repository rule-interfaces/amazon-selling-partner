import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScopeOfWork: Hashable, Sendable, JSON.Coded {
        public var asin: String?
        public var title: String?
        public var quantity: Int64?
        @Named("requiredSkills")
        public var requiredSkills: [String]?

        public init(asin: String? = nil, title: String? = nil, quantity: Int64? = nil, requiredSkills: [String]? = nil) {
            self.asin = asin
            self.title = title
            self.quantity = quantity
            self.requiredSkills = requiredSkills
        }
    }
}
