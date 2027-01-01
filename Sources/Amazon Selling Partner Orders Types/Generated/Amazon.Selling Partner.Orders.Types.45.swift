import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemCondition: Hashable, Sendable, JSON.Coded {
        @Named("conditionType")
        public var conditionType: String?
        @Named("conditionSubtype")
        public var conditionSubtype: String?
        @Named("conditionNote")
        public var conditionNote: String?

        public init(conditionType: String? = nil, conditionSubtype: String? = nil, conditionNote: String? = nil) {
            self.conditionType = conditionType
            self.conditionSubtype = conditionSubtype
            self.conditionNote = conditionNote
        }
    }
}
