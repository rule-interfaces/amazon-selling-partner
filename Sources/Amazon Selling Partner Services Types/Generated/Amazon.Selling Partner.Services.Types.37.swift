import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceJobProvider: Hashable, Sendable, JSON.Coded {
        @Named("serviceJobProviderId")
        public var serviceJobProviderId: String?
        @Named("providerServiceJobReferenceId")
        public var providerServiceJobReferenceId: String?

        public init(serviceJobProviderId: String? = nil, providerServiceJobReferenceId: String? = nil) {
            self.serviceJobProviderId = serviceJobProviderId
            self.providerServiceJobReferenceId = providerServiceJobReferenceId
        }
    }
}
