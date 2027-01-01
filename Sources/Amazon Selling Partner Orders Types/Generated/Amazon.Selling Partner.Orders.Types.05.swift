import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Alias: Hashable, Sendable, JSON.Coded {
        @Named("aliasId")
        public var aliasId: String
        @Named("aliasType")
        public var aliasType: String

        public init(aliasId: String, aliasType: String) {
            self.aliasId = aliasId
            self.aliasType = aliasType
        }
    }
}
