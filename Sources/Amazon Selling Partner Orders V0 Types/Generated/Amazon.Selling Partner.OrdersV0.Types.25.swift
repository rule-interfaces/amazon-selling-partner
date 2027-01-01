import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegulatedInformation: Hashable, Sendable, JSON.Coded {
        @Named("Fields")
        public var fields: [Amazon.`Selling Partner`.OrdersV0.RegulatedInformationField]

        public init(fields: [Amazon.`Selling Partner`.OrdersV0.RegulatedInformationField]) {
            self.fields = fields
        }
    }
}
