import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppointmentResource: Hashable, Sendable, JSON.Coded {
        @Named("resourceId")
        public var resourceId: String?

        public init(resourceId: String? = nil) {
            self.resourceId = resourceId
        }
    }
}
