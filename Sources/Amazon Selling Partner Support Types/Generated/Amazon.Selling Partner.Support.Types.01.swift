import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Support {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListContactsResult: Hashable, Sendable, JSON.Coded {
        public var contacts: [Amazon.`Selling Partner`.Support.Contact]
        @Named("nextToken")
        public var nextToken: String?

        public init(contacts: [Amazon.`Selling Partner`.Support.Contact], nextToken: String? = nil) {
            self.contacts = contacts
            self.nextToken = nextToken
        }
    }
}
