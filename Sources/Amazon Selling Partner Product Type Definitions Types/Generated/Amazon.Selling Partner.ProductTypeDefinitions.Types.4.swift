public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductTypeDefinitions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SchemaLink: Hashable, Sendable, JSON.Coded {
        public var link: Amazon.`Selling Partner`.ProductTypeDefinitions.SchemaLink.Link
        public var checksum: String

        public init(link: Amazon.`Selling Partner`.ProductTypeDefinitions.SchemaLink.Link, checksum: String) {
            self.link = link
            self.checksum = checksum
        }
    }
}

extension Amazon.`Selling Partner`.ProductTypeDefinitions.SchemaLink {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Link: Hashable, Sendable, JSON.Coded {
        public var resource: String
        public var verb: String

        public init(resource: String, verb: String) {
            self.resource = resource
            self.verb = verb
        }
    }
}
