import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Technician: Hashable, Sendable, JSON.Coded {
        @Named("technicianId")
        public var technicianId: String?
        public var name: String?

        public init(technicianId: String? = nil, name: String? = nil) {
            self.technicianId = technicianId
            self.name = name
        }
    }
}
