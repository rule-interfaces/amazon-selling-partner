import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmazonPrograms: Hashable, Sendable, JSON.Coded {
        @Named("Programs")
        public var programs: [String]

        public init(programs: [String]) {
            self.programs = programs
        }
    }
}
