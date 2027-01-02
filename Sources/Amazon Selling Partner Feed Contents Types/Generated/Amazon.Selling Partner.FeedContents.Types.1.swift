import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FeedContents {
    public enum ListingsFeedMessage: Hashable, Sendable, JSON.Coded {
        indirect case update(Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.Update)
        indirect case delete(Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.Delete)
        indirect case partialUpdate(Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.PartialUpdate)
        indirect case patch(Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.Patch)
        case other(JSON)
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.Update.OperationType {
    public var description: String { rawValue }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.Update.Requirements {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LISTING": .listing
            case "LISTING_PRODUCT_ONLY": .listingProductOnly
            case "LISTING_OFFER_ONLY": .listingOfferOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .listing: "LISTING"
        case .listingProductOnly: "LISTING_PRODUCT_ONLY"
        case .listingOfferOnly: "LISTING_OFFER_ONLY"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.Update {
    public enum OperationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case update = "UPDATE"
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.Update {
    public enum Requirements: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case listing
        case listingProductOnly
        case listingOfferOnly
        case other(String)
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.Delete.OperationType {
    public var description: String { rawValue }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.Delete {
    public enum OperationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case delete = "DELETE"
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.PartialUpdate.OperationType {
    public var description: String { rawValue }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.PartialUpdate {
    public enum OperationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case partialUpdate = "PARTIAL_UPDATE"
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.Patch.OperationType {
    public var description: String { rawValue }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.Patch.Patches.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add": .add
            case "replace": .replace
            case "merge": .merge
            case "delete": .delete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "add"
        case .replace: "replace"
        case .merge: "merge"
        case .delete: "delete"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.Patch.Patches {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case replace
        case merge
        case delete
        case other(String)
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.Patch {
    public enum OperationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case patch = "PATCH"
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.Patch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Patches: Hashable, Sendable, JSON.Coded {
        public var op: Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.Patch.Patches.Op
        public var path: String
        public var value: [JSON]?

        public init(op: Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.Patch.Patches.Op, path: String, value: [JSON]? = nil) {
            self.op = op
            self.path = path
            self.value = value
        }
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage {
    public static var coder: Amazon.`Selling Partner`.FeedContents.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["operationType"] == .string("UPDATE") { return .update(try Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.Update.coder.parse(json: json)) }
                if json.isObject && json["operationType"] == .string("PARTIAL_UPDATE") {
                    return .partialUpdate(try Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.PartialUpdate.coder.parse(json: json))
                }
                if json.isObject && json["operationType"] == .string("PATCH") { return .patch(try Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.Patch.coder.parse(json: json)) }
                if json.isObject && json["operationType"] == .string("DELETE") { return .delete(try Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.Delete.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .update(let value): try Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.Update.coder.json(value)
                case .delete(let value): try Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.Delete.coder.json(value)
                case .partialUpdate(let value): try Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.PartialUpdate.coder.json(value)
                case .patch(let value): try Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.Patch.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("messageId")
        public var messageId: Int64
        public var sku: String
        @Named("operationType")
        public let operationType: Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.Update.OperationType
        @Named("productType")
        public var productType: String
        public var attributes: JSON
        public var requirements: Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.Update.Requirements?
        public var patches: JSON?

        public init(
            messageId: Int64,
            sku: String,
            productType: String,
            attributes: JSON,
            requirements: Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.Update.Requirements? = nil,
            patches: JSON? = nil
        ) {
            self.messageId = messageId
            self.sku = sku
            self.productType = productType
            self.attributes = attributes
            self.requirements = requirements
            self.patches = patches
            self.operationType = .update
        }

        private init(
            messageId: Int64,
            sku: String,
            operationType: Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.Update.OperationType,
            productType: String,
            attributes: JSON,
            requirements: Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.Update.Requirements?,
            patches: JSON?
        ) {
            self.messageId = messageId
            self.sku = sku
            self.operationType = operationType
            self.productType = productType
            self.attributes = attributes
            self.requirements = requirements
            self.patches = patches
        }
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("messageId")
        public var messageId: Int64
        public var sku: String
        @Named("operationType")
        public let operationType: Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.Delete.OperationType
        @Named("productType")
        public var productType: JSON?
        public var requirements: JSON?
        public var attributes: JSON?
        public var patches: JSON?

        public init(messageId: Int64, sku: String, productType: JSON? = nil, requirements: JSON? = nil, attributes: JSON? = nil, patches: JSON? = nil) {
            self.messageId = messageId
            self.sku = sku
            self.productType = productType
            self.requirements = requirements
            self.attributes = attributes
            self.patches = patches
            self.operationType = .delete
        }

        private init(
            messageId: Int64,
            sku: String,
            operationType: Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.Delete.OperationType,
            productType: JSON?,
            requirements: JSON?,
            attributes: JSON?,
            patches: JSON?
        ) {
            self.messageId = messageId
            self.sku = sku
            self.operationType = operationType
            self.productType = productType
            self.requirements = requirements
            self.attributes = attributes
            self.patches = patches
        }
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PartialUpdate: Hashable, Sendable, JSON.Coded {
        @Named("messageId")
        public var messageId: Int64
        public var sku: String
        @Named("operationType")
        public let operationType: Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.PartialUpdate.OperationType
        @Named("productType")
        public var productType: String
        public var attributes: JSON
        public var requirements: JSON?
        public var patches: JSON?

        public init(messageId: Int64, sku: String, productType: String, attributes: JSON, requirements: JSON? = nil, patches: JSON? = nil) {
            self.messageId = messageId
            self.sku = sku
            self.productType = productType
            self.attributes = attributes
            self.requirements = requirements
            self.patches = patches
            self.operationType = .partialUpdate
        }

        private init(
            messageId: Int64,
            sku: String,
            operationType: Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.PartialUpdate.OperationType,
            productType: String,
            attributes: JSON,
            requirements: JSON?,
            patches: JSON?
        ) {
            self.messageId = messageId
            self.sku = sku
            self.operationType = operationType
            self.productType = productType
            self.attributes = attributes
            self.requirements = requirements
            self.patches = patches
        }
    }
}

extension Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Patch: Hashable, Sendable, JSON.Coded {
        @Named("messageId")
        public var messageId: Int64
        public var sku: String
        @Named("operationType")
        public let operationType: Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.Patch.OperationType
        @Named("productType")
        public var productType: String
        public var patches: [Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.Patch.Patches]
        public var requirements: JSON?
        public var attributes: JSON?

        public init(
            messageId: Int64,
            sku: String,
            productType: String,
            patches: [Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.Patch.Patches],
            requirements: JSON? = nil,
            attributes: JSON? = nil
        ) {
            self.messageId = messageId
            self.sku = sku
            self.productType = productType
            self.patches = patches
            self.requirements = requirements
            self.attributes = attributes
            self.operationType = .patch
        }

        private init(
            messageId: Int64,
            sku: String,
            operationType: Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.Patch.OperationType,
            productType: String,
            patches: [Amazon.`Selling Partner`.FeedContents.ListingsFeedMessage.Patch.Patches],
            requirements: JSON?,
            attributes: JSON?
        ) {
            self.messageId = messageId
            self.sku = sku
            self.operationType = operationType
            self.productType = productType
            self.patches = patches
            self.requirements = requirements
            self.attributes = attributes
        }
    }
}
