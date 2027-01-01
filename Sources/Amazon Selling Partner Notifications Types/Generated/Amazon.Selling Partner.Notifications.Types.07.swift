import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Notifications {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestNotification: Hashable, Sendable, JSON.Coded {
        @Named("payloadVersion")
        public var payloadVersion: String
        @Named("testScenario")
        public var testScenario: String?

        public init(payloadVersion: String, testScenario: String? = nil) {
            self.payloadVersion = payloadVersion
            self.testScenario = testScenario
        }
    }
}
