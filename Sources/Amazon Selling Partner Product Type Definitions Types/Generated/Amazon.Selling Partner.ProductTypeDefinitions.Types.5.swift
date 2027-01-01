import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductTypeDefinitions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PropertyGroup: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var description: String?
        @Named("propertyNames")
        public var propertyNames: [String]?

        public init(title: String? = nil, description: String? = nil, propertyNames: [String]? = nil) {
            self.title = title
            self.description = description
            self.propertyNames = propertyNames
        }
    }
}
