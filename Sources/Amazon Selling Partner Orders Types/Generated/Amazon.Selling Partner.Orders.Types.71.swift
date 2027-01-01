import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SerialNumberRequirement: Hashable, Sendable, JSON.Coded {
        @Named("requirementType")
        public var requirementType: String?

        public init(requirementType: String? = nil) {
            self.requirementType = requirementType
        }
    }
}
