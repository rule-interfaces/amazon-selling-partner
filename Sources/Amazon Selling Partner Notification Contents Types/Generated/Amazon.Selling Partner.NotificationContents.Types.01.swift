import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnyOfferChanged: Hashable, Sendable, JSON.Coded {
        @Named("NotificationVersion")
        public var notificationVersion: String
        @Named("NotificationType")
        public var notificationType: String
        @Named("PayloadVersion")
        public var payloadVersion: String
        @Named("EventTime")
        public var eventTime: String
        @Named("NotificationMetadata")
        public var notificationMetadata: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.NotificationMetadata
        @Named("Payload")
        public var payload: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload
        @Rest
        public var additional: [String: JSON]

        public init(
            notificationVersion: String,
            notificationType: String,
            payloadVersion: String,
            eventTime: String,
            notificationMetadata: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.NotificationMetadata,
            payload: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload,
            additional: [String: JSON] = [:]
        ) {
            self.notificationVersion = notificationVersion
            self.notificationType = notificationType
            self.payloadVersion = payloadVersion
            self.eventTime = eventTime
            self.notificationMetadata = notificationMetadata
            self.payload = payload
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.LowestPrices.TheFirstAnyOfSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LandedPrice: Hashable, Sendable, JSON.Coded {
        @Named("Amount")
        public var amount: JSON.Decimal
        @Named("CurrencyCode")
        public var currencyCode: String
        @Rest
        public var additional: [String: JSON]

        public init(amount: JSON.Decimal, currencyCode: String, additional: [String: JSON] = [:]) {
            self.amount = amount
            self.currencyCode = currencyCode
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.LowestPrices.TheFirstAnyOfSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListingPrice: Hashable, Sendable, JSON.Coded {
        @Named("Amount")
        public var amount: JSON.Decimal
        @Named("CurrencyCode")
        public var currencyCode: String
        @Rest
        public var additional: [String: JSON]

        public init(amount: JSON.Decimal, currencyCode: String, additional: [String: JSON] = [:]) {
            self.amount = amount
            self.currencyCode = currencyCode
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.LowestPrices.TheFirstAnyOfSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Shipping: Hashable, Sendable, JSON.Coded {
        @Named("Amount")
        public var amount: JSON.Decimal
        @Named("CurrencyCode")
        public var currencyCode: String
        @Rest
        public var additional: [String: JSON]

        public init(amount: JSON.Decimal, currencyCode: String, additional: [String: JSON] = [:]) {
            self.amount = amount
            self.currencyCode = currencyCode
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.LowestPrices.TheSecondAnyOfSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LandedPrice: Hashable, Sendable, JSON.Coded {
        @Named("Amount")
        public var amount: JSON.Decimal
        @Named("CurrencyCode")
        public var currencyCode: String
        @Rest
        public var additional: [String: JSON]

        public init(amount: JSON.Decimal, currencyCode: String, additional: [String: JSON] = [:]) {
            self.amount = amount
            self.currencyCode = currencyCode
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.LowestPrices.TheSecondAnyOfSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListingPrice: Hashable, Sendable, JSON.Coded {
        @Named("Amount")
        public var amount: JSON.Decimal
        @Named("CurrencyCode")
        public var currencyCode: String
        @Rest
        public var additional: [String: JSON]

        public init(amount: JSON.Decimal, currencyCode: String, additional: [String: JSON] = [:]) {
            self.amount = amount
            self.currencyCode = currencyCode
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.LowestPrices.TheSecondAnyOfSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Shipping: Hashable, Sendable, JSON.Coded {
        @Named("Amount")
        public var amount: JSON.Decimal
        @Named("CurrencyCode")
        public var currencyCode: String
        @Rest
        public var additional: [String: JSON]

        public init(amount: JSON.Decimal, currencyCode: String, additional: [String: JSON] = [:]) {
            self.amount = amount
            self.currencyCode = currencyCode
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.LowestPrices.TheSecondAnyOfSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Points: Hashable, Sendable, JSON.Coded {
        @Named("PointsNumber")
        public var pointsNumber: Int64
        @Rest
        public var additional: [String: JSON]

        public init(pointsNumber: Int64, additional: [String: JSON] = [:]) {
            self.pointsNumber = pointsNumber
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.LowestPrices {
    public static var coder: Amazon.`Selling Partner`.NotificationContents.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Amazon.`Selling Partner`.NotificationContents.has(json, ["Condition", "FulfillmentChannel", "LandedPrice", "ListingPrice", "Shipping", "Points"]) {
                    return .theSecondAnyOfSchema(
                        try Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.LowestPrices.TheSecondAnyOfSchema.coder.parse(json: json)
                    )
                }
                if json.isObject && Amazon.`Selling Partner`.NotificationContents.has(json, ["Condition", "FulfillmentChannel", "LandedPrice", "ListingPrice", "Shipping"]) {
                    return .theFirstAnyOfSchema(
                        try Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.LowestPrices.TheFirstAnyOfSchema.coder.parse(json: json)
                    )
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .theFirstAnyOfSchema(let value):
                    try Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.LowestPrices.TheFirstAnyOfSchema.coder.json(value)

                case .theSecondAnyOfSchema(let value):
                    try Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.LowestPrices.TheSecondAnyOfSchema.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.LowestPrices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TheFirstAnyOfSchema: Hashable, Sendable, JSON.Coded {
        @Named("Condition")
        public var condition: String
        @Named("FulfillmentChannel")
        public var fulfillmentChannel: String
        @Named("LandedPrice")
        public var landedPrice: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.LowestPrices.TheFirstAnyOfSchema.LandedPrice
        @Named("ListingPrice")
        public var listingPrice: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.LowestPrices.TheFirstAnyOfSchema.ListingPrice
        @Named("Shipping")
        public var shipping: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.LowestPrices.TheFirstAnyOfSchema.Shipping
        @Rest
        public var additional: [String: JSON]

        public init(
            condition: String,
            fulfillmentChannel: String,
            landedPrice: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.LowestPrices.TheFirstAnyOfSchema.LandedPrice,
            listingPrice: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.LowestPrices.TheFirstAnyOfSchema.ListingPrice,
            shipping: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.LowestPrices.TheFirstAnyOfSchema.Shipping,
            additional: [String: JSON] = [:]
        ) {
            self.condition = condition
            self.fulfillmentChannel = fulfillmentChannel
            self.landedPrice = landedPrice
            self.listingPrice = listingPrice
            self.shipping = shipping
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.LowestPrices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TheSecondAnyOfSchema: Hashable, Sendable, JSON.Coded {
        @Named("Condition")
        public var condition: String
        @Named("FulfillmentChannel")
        public var fulfillmentChannel: String
        @Named("LandedPrice")
        public var landedPrice: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.LowestPrices.TheSecondAnyOfSchema.LandedPrice
        @Named("ListingPrice")
        public var listingPrice: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.LowestPrices.TheSecondAnyOfSchema.ListingPrice
        @Named("Shipping")
        public var shipping: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.LowestPrices.TheSecondAnyOfSchema.Shipping
        @Named("Points")
        public var points: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.LowestPrices.TheSecondAnyOfSchema.Points
        @Rest
        public var additional: [String: JSON]

        public init(
            condition: String,
            fulfillmentChannel: String,
            landedPrice: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.LowestPrices.TheSecondAnyOfSchema.LandedPrice,
            listingPrice: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.LowestPrices.TheSecondAnyOfSchema.ListingPrice,
            shipping: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.LowestPrices.TheSecondAnyOfSchema.Shipping,
            points: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.LowestPrices.TheSecondAnyOfSchema.Points,
            additional: [String: JSON] = [:]
        ) {
            self.condition = condition
            self.fulfillmentChannel = fulfillmentChannel
            self.landedPrice = landedPrice
            self.listingPrice = listingPrice
            self.shipping = shipping
            self.points = points
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.BuyBoxPrices.TheFirstAnyOfSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LandedPrice: Hashable, Sendable, JSON.Coded {
        @Named("Amount")
        public var amount: JSON.Decimal
        @Named("CurrencyCode")
        public var currencyCode: String
        @Rest
        public var additional: [String: JSON]

        public init(amount: JSON.Decimal, currencyCode: String, additional: [String: JSON] = [:]) {
            self.amount = amount
            self.currencyCode = currencyCode
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.BuyBoxPrices.TheFirstAnyOfSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListingPrice: Hashable, Sendable, JSON.Coded {
        @Named("Amount")
        public var amount: JSON.Decimal
        @Named("CurrencyCode")
        public var currencyCode: String
        @Rest
        public var additional: [String: JSON]

        public init(amount: JSON.Decimal, currencyCode: String, additional: [String: JSON] = [:]) {
            self.amount = amount
            self.currencyCode = currencyCode
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.BuyBoxPrices.TheFirstAnyOfSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Shipping: Hashable, Sendable, JSON.Coded {
        @Named("Amount")
        public var amount: JSON.Decimal
        @Named("CurrencyCode")
        public var currencyCode: String
        @Rest
        public var additional: [String: JSON]

        public init(amount: JSON.Decimal, currencyCode: String, additional: [String: JSON] = [:]) {
            self.amount = amount
            self.currencyCode = currencyCode
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.BuyBoxPrices.TheSecondAnyOfSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LandedPrice: Hashable, Sendable, JSON.Coded {
        @Named("Amount")
        public var amount: JSON.Decimal
        @Named("CurrencyCode")
        public var currencyCode: String
        @Rest
        public var additional: [String: JSON]

        public init(amount: JSON.Decimal, currencyCode: String, additional: [String: JSON] = [:]) {
            self.amount = amount
            self.currencyCode = currencyCode
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.BuyBoxPrices.TheSecondAnyOfSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListingPrice: Hashable, Sendable, JSON.Coded {
        @Named("Amount")
        public var amount: JSON.Decimal
        @Named("CurrencyCode")
        public var currencyCode: String
        @Rest
        public var additional: [String: JSON]

        public init(amount: JSON.Decimal, currencyCode: String, additional: [String: JSON] = [:]) {
            self.amount = amount
            self.currencyCode = currencyCode
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.BuyBoxPrices.TheSecondAnyOfSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Shipping: Hashable, Sendable, JSON.Coded {
        @Named("Amount")
        public var amount: JSON.Decimal
        @Named("CurrencyCode")
        public var currencyCode: String
        @Rest
        public var additional: [String: JSON]

        public init(amount: JSON.Decimal, currencyCode: String, additional: [String: JSON] = [:]) {
            self.amount = amount
            self.currencyCode = currencyCode
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.BuyBoxPrices.TheSecondAnyOfSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Points: Hashable, Sendable, JSON.Coded {
        @Named("PointsNumber")
        public var pointsNumber: Int64
        @Rest
        public var additional: [String: JSON]

        public init(pointsNumber: Int64, additional: [String: JSON] = [:]) {
            self.pointsNumber = pointsNumber
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.BuyBoxPrices {
    public static var coder: Amazon.`Selling Partner`.NotificationContents.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Amazon.`Selling Partner`.NotificationContents.has(json, ["Condition", "LandedPrice", "ListingPrice", "Shipping", "Points"]) {
                    return .theSecondAnyOfSchema(
                        try Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.BuyBoxPrices.TheSecondAnyOfSchema.coder.parse(json: json)
                    )
                }
                if json.isObject && Amazon.`Selling Partner`.NotificationContents.has(json, ["Condition", "LandedPrice", "ListingPrice", "Shipping"]) {
                    return .theFirstAnyOfSchema(
                        try Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.BuyBoxPrices.TheFirstAnyOfSchema.coder.parse(json: json)
                    )
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .theFirstAnyOfSchema(let value):
                    try Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.BuyBoxPrices.TheFirstAnyOfSchema.coder.json(value)

                case .theSecondAnyOfSchema(let value):
                    try Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.BuyBoxPrices.TheSecondAnyOfSchema.coder.json(value)

                case .other(let value): value
                }
            }
        )
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.BuyBoxPrices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TheFirstAnyOfSchema: Hashable, Sendable, JSON.Coded {
        @Named("Condition")
        public var condition: String
        @Named("LandedPrice")
        public var landedPrice: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.BuyBoxPrices.TheFirstAnyOfSchema.LandedPrice
        @Named("ListingPrice")
        public var listingPrice: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.BuyBoxPrices.TheFirstAnyOfSchema.ListingPrice
        @Named("Shipping")
        public var shipping: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.BuyBoxPrices.TheFirstAnyOfSchema.Shipping
        @Rest
        public var additional: [String: JSON]

        public init(
            condition: String,
            landedPrice: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.BuyBoxPrices.TheFirstAnyOfSchema.LandedPrice,
            listingPrice: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.BuyBoxPrices.TheFirstAnyOfSchema.ListingPrice,
            shipping: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.BuyBoxPrices.TheFirstAnyOfSchema.Shipping,
            additional: [String: JSON] = [:]
        ) {
            self.condition = condition
            self.landedPrice = landedPrice
            self.listingPrice = listingPrice
            self.shipping = shipping
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.BuyBoxPrices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TheSecondAnyOfSchema: Hashable, Sendable, JSON.Coded {
        @Named("Condition")
        public var condition: String
        @Named("LandedPrice")
        public var landedPrice: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.BuyBoxPrices.TheSecondAnyOfSchema.LandedPrice
        @Named("ListingPrice")
        public var listingPrice: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.BuyBoxPrices.TheSecondAnyOfSchema.ListingPrice
        @Named("Shipping")
        public var shipping: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.BuyBoxPrices.TheSecondAnyOfSchema.Shipping
        @Named("Points")
        public var points: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.BuyBoxPrices.TheSecondAnyOfSchema.Points
        @Rest
        public var additional: [String: JSON]

        public init(
            condition: String,
            landedPrice: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.BuyBoxPrices.TheSecondAnyOfSchema.LandedPrice,
            listingPrice: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.BuyBoxPrices.TheSecondAnyOfSchema.ListingPrice,
            shipping: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.BuyBoxPrices.TheSecondAnyOfSchema.Shipping,
            points: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.BuyBoxPrices.TheSecondAnyOfSchema.Points,
            additional: [String: JSON] = [:]
        ) {
            self.condition = condition
            self.landedPrice = landedPrice
            self.listingPrice = listingPrice
            self.shipping = shipping
            self.points = points
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NumberOfOffers: Hashable, Sendable, JSON.Coded {
        @Named("Condition")
        public var condition: String
        @Named("FulfillmentChannel")
        public var fulfillmentChannel: String
        @Named("OfferCount")
        public var offerCount: Int64
        @Rest
        public var additional: [String: JSON]

        public init(condition: String, fulfillmentChannel: String, offerCount: Int64, additional: [String: JSON] = [:]) {
            self.condition = condition
            self.fulfillmentChannel = fulfillmentChannel
            self.offerCount = offerCount
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary {
    public enum LowestPrices: Hashable, Sendable, JSON.Coded {
        indirect case theFirstAnyOfSchema(Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.LowestPrices.TheFirstAnyOfSchema)
        indirect case theSecondAnyOfSchema(Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.LowestPrices.TheSecondAnyOfSchema)
        case other(JSON)
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary {
    public enum BuyBoxPrices: Hashable, Sendable, JSON.Coded {
        indirect case theFirstAnyOfSchema(Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.BuyBoxPrices.TheFirstAnyOfSchema)
        indirect case theSecondAnyOfSchema(Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.BuyBoxPrices.TheSecondAnyOfSchema)
        case other(JSON)
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListPrice: Hashable, Sendable, JSON.Coded {
        @Named("Amount")
        public var amount: JSON.Decimal
        @Named("CurrencyCode")
        public var currencyCode: String
        @Rest
        public var additional: [String: JSON]

        public init(amount: JSON.Decimal, currencyCode: String, additional: [String: JSON] = [:]) {
            self.amount = amount
            self.currencyCode = currencyCode
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MinimumAdvertisedPrice: Hashable, Sendable, JSON.Coded {
        @Named("Amount")
        public var amount: JSON.Decimal
        @Named("CurrencyCode")
        public var currencyCode: String
        @Rest
        public var additional: [String: JSON]

        public init(amount: JSON.Decimal, currencyCode: String, additional: [String: JSON] = [:]) {
            self.amount = amount
            self.currencyCode = currencyCode
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuggestedLowerPricePlusShipping: Hashable, Sendable, JSON.Coded {
        @Named("Amount")
        public var amount: JSON.Decimal
        @Named("CurrencyCode")
        public var currencyCode: String
        @Rest
        public var additional: [String: JSON]

        public init(amount: JSON.Decimal, currencyCode: String, additional: [String: JSON] = [:]) {
            self.amount = amount
            self.currencyCode = currencyCode
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SalesRankings: Hashable, Sendable, JSON.Coded {
        @Named("ProductCategoryId")
        public var productCategoryId: String
        @Named("Rank")
        public var rank: Int64
        @Rest
        public var additional: [String: JSON]

        public init(productCategoryId: String, rank: Int64, additional: [String: JSON] = [:]) {
            self.productCategoryId = productCategoryId
            self.rank = rank
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NumberOfBuyBoxEligibleOffers: Hashable, Sendable, JSON.Coded {
        @Named("Condition")
        public var condition: String
        @Named("FulfillmentChannel")
        public var fulfillmentChannel: String
        @Named("OfferCount")
        public var offerCount: Int64
        @Rest
        public var additional: [String: JSON]

        public init(condition: String, fulfillmentChannel: String, offerCount: Int64, additional: [String: JSON] = [:]) {
            self.condition = condition
            self.fulfillmentChannel = fulfillmentChannel
            self.offerCount = offerCount
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompetitivePriceThreshold: Hashable, Sendable, JSON.Coded {
        @Named("Amount")
        public var amount: JSON.Decimal
        @Named("CurrencyCode")
        public var currencyCode: String
        @Rest
        public var additional: [String: JSON]

        public init(amount: JSON.Decimal, currencyCode: String, additional: [String: JSON] = [:]) {
            self.amount = amount
            self.currencyCode = currencyCode
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Offers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SellerFeedbackRating: Hashable, Sendable, JSON.Coded {
        @Named("FeedbackCount")
        public var feedbackCount: Int64
        @Named("SellerPositiveFeedbackRating")
        public var sellerPositiveFeedbackRating: Int64
        @Rest
        public var additional: [String: JSON]

        public init(feedbackCount: Int64, sellerPositiveFeedbackRating: Int64, additional: [String: JSON] = [:]) {
            self.feedbackCount = feedbackCount
            self.sellerPositiveFeedbackRating = sellerPositiveFeedbackRating
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Offers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingTime: Hashable, Sendable, JSON.Coded {
        @Named("MinimumHours")
        public var minimumHours: Int64
        @Named("MaximumHours")
        public var maximumHours: Int64
        @Named("AvailabilityType")
        public var availabilityType: String
        @Named("AvailableDate")
        public var availableDate: String
        @Rest
        public var additional: [String: JSON]

        public init(minimumHours: Int64, maximumHours: Int64, availabilityType: String, availableDate: String, additional: [String: JSON] = [:]) {
            self.minimumHours = minimumHours
            self.maximumHours = maximumHours
            self.availabilityType = availabilityType
            self.availableDate = availableDate
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Offers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListingPrice: Hashable, Sendable, JSON.Coded {
        @Named("Amount")
        public var amount: JSON.Decimal
        @Named("CurrencyCode")
        public var currencyCode: String
        @Rest
        public var additional: [String: JSON]

        public init(amount: JSON.Decimal, currencyCode: String, additional: [String: JSON] = [:]) {
            self.amount = amount
            self.currencyCode = currencyCode
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Offers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Points: Hashable, Sendable, JSON.Coded {
        @Named("PointsNumber")
        public var pointsNumber: Int64
        @Rest
        public var additional: [String: JSON]

        public init(pointsNumber: Int64, additional: [String: JSON] = [:]) {
            self.pointsNumber = pointsNumber
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Offers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Shipping: Hashable, Sendable, JSON.Coded {
        @Named("Amount")
        public var amount: JSON.Decimal
        @Named("CurrencyCode")
        public var currencyCode: String
        @Rest
        public var additional: [String: JSON]

        public init(amount: JSON.Decimal, currencyCode: String, additional: [String: JSON] = [:]) {
            self.amount = amount
            self.currencyCode = currencyCode
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Offers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipsFrom: Hashable, Sendable, JSON.Coded {
        @Named("Country")
        public var country: String
        @Named("State")
        public var state: String
        @Rest
        public var additional: [String: JSON]

        public init(country: String, state: String, additional: [String: JSON] = [:]) {
            self.country = country
            self.state = state
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Offers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrimeInformation: Hashable, Sendable, JSON.Coded {
        @Named("IsOfferPrime")
        public var isOfferPrime: Bool
        @Named("IsOfferNationalPrime")
        public var isOfferNationalPrime: Bool
        @Rest
        public var additional: [String: JSON]

        public init(isOfferPrime: Bool, isOfferNationalPrime: Bool, additional: [String: JSON] = [:]) {
            self.isOfferPrime = isOfferPrime
            self.isOfferNationalPrime = isOfferNationalPrime
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfferChangeTrigger: Hashable, Sendable, JSON.Coded {
        @Named("MarketplaceId")
        public var marketplaceId: String
        @Named("ASIN")
        public var asin: String
        @Named("ItemCondition")
        public var itemCondition: String
        @Named("TimeOfOfferChange")
        public var timeOfOfferChange: String
        @Named("OfferChangeType")
        public var offerChangeType: String
        @Rest
        public var additional: [String: JSON]

        public init(marketplaceId: String, asin: String, itemCondition: String, timeOfOfferChange: String, offerChangeType: String, additional: [String: JSON] = [:]) {
            self.marketplaceId = marketplaceId
            self.asin = asin
            self.itemCondition = itemCondition
            self.timeOfOfferChange = timeOfOfferChange
            self.offerChangeType = offerChangeType
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Summary: Hashable, Sendable, JSON.Coded {
        @Named("NumberOfOffers")
        public var numberOfOffers: [Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.NumberOfOffers]
        @Named("LowestPrices")
        public var lowestPrices: [Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.LowestPrices]
        @Named("BuyBoxPrices")
        public var buyBoxPrices: [Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.BuyBoxPrices]
        @Named("ListPrice")
        public var listPrice: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.ListPrice
        @Named("MinimumAdvertisedPrice")
        public var minimumAdvertisedPrice: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.MinimumAdvertisedPrice
        @Named("SuggestedLowerPricePlusShipping")
        public var suggestedLowerPricePlusShipping: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.SuggestedLowerPricePlusShipping
        @Named("TotalBuyBoxEligibleOffers")
        public var totalBuyBoxEligibleOffers: Int64
        @Named("SalesRankings")
        public var salesRankings: [Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.SalesRankings]
        @Named("NumberOfBuyBoxEligibleOffers")
        public var numberOfBuyBoxEligibleOffers: [Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.NumberOfBuyBoxEligibleOffers]
        @Named("CompetitivePriceThreshold")
        public var competitivePriceThreshold: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.CompetitivePriceThreshold
        @Rest
        public var additional: [String: JSON]

        public init(
            numberOfOffers: [Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.NumberOfOffers],
            lowestPrices: [Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.LowestPrices],
            buyBoxPrices: [Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.BuyBoxPrices],
            listPrice: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.ListPrice,
            minimumAdvertisedPrice: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.MinimumAdvertisedPrice,
            suggestedLowerPricePlusShipping: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.SuggestedLowerPricePlusShipping,
            totalBuyBoxEligibleOffers: Int64,
            salesRankings: [Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.SalesRankings],
            numberOfBuyBoxEligibleOffers: [Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.NumberOfBuyBoxEligibleOffers],
            competitivePriceThreshold: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary.CompetitivePriceThreshold,
            additional: [String: JSON] = [:]
        ) {
            self.numberOfOffers = numberOfOffers
            self.lowestPrices = lowestPrices
            self.buyBoxPrices = buyBoxPrices
            self.listPrice = listPrice
            self.minimumAdvertisedPrice = minimumAdvertisedPrice
            self.suggestedLowerPricePlusShipping = suggestedLowerPricePlusShipping
            self.totalBuyBoxEligibleOffers = totalBuyBoxEligibleOffers
            self.salesRankings = salesRankings
            self.numberOfBuyBoxEligibleOffers = numberOfBuyBoxEligibleOffers
            self.competitivePriceThreshold = competitivePriceThreshold
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Offers: Hashable, Sendable, JSON.Coded {
        @Named("SellerId")
        public var sellerId: String
        @Named("SubCondition")
        public var subCondition: String
        @Named("SellerFeedbackRating")
        public var sellerFeedbackRating: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Offers.SellerFeedbackRating
        @Named("ShippingTime")
        public var shippingTime: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Offers.ShippingTime
        @Named("ListingPrice")
        public var listingPrice: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Offers.ListingPrice
        @Named("Points")
        public var points: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Offers.Points
        @Named("Shipping")
        public var shipping: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Offers.Shipping
        @Named("ShipsFrom")
        public var shipsFrom: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Offers.ShipsFrom
        @Named("IsFulfilledByAmazon")
        public var isFulfilledByAmazon: Bool
        @Named("PrimeInformation")
        public var primeInformation: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Offers.PrimeInformation
        @Named("IsExpeditedShippingAvailable")
        public var isExpeditedShippingAvailable: Bool
        @Named("IsFeaturedMerchant")
        public var isFeaturedMerchant: Bool
        @Named("ShipsDomestically")
        public var shipsDomestically: Bool
        @Named("ShipsInternationally")
        public var shipsInternationally: Bool
        @Rest
        public var additional: [String: JSON]

        public init(
            sellerId: String,
            subCondition: String,
            sellerFeedbackRating: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Offers.SellerFeedbackRating,
            shippingTime: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Offers.ShippingTime,
            listingPrice: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Offers.ListingPrice,
            points: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Offers.Points,
            shipping: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Offers.Shipping,
            shipsFrom: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Offers.ShipsFrom,
            isFulfilledByAmazon: Bool,
            primeInformation: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Offers.PrimeInformation,
            isExpeditedShippingAvailable: Bool,
            isFeaturedMerchant: Bool,
            shipsDomestically: Bool,
            shipsInternationally: Bool,
            additional: [String: JSON] = [:]
        ) {
            self.sellerId = sellerId
            self.subCondition = subCondition
            self.sellerFeedbackRating = sellerFeedbackRating
            self.shippingTime = shippingTime
            self.listingPrice = listingPrice
            self.points = points
            self.shipping = shipping
            self.shipsFrom = shipsFrom
            self.isFulfilledByAmazon = isFulfilledByAmazon
            self.primeInformation = primeInformation
            self.isExpeditedShippingAvailable = isExpeditedShippingAvailable
            self.isFeaturedMerchant = isFeaturedMerchant
            self.shipsDomestically = shipsDomestically
            self.shipsInternationally = shipsInternationally
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnyOfferChangedNotification: Hashable, Sendable, JSON.Coded {
        @Named("SellerId")
        public var sellerId: String
        @Named("OfferChangeTrigger")
        public var offerChangeTrigger: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.OfferChangeTrigger
        @Named("Summary")
        public var summary: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary
        @Named("Offers")
        public var offers: [Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Offers]
        @Rest
        public var additional: [String: JSON]

        public init(
            sellerId: String,
            offerChangeTrigger: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.OfferChangeTrigger,
            summary: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Summary,
            offers: [Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification.Offers],
            additional: [String: JSON] = [:]
        ) {
            self.sellerId = sellerId
            self.offerChangeTrigger = offerChangeTrigger
            self.summary = summary
            self.offers = offers
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationMetadata: Hashable, Sendable, JSON.Coded {
        @Named("ApplicationId")
        public var applicationId: String
        @Named("SubscriptionId")
        public var subscriptionId: String
        @Named("PublishTime")
        public var publishTime: String
        @Named("NotificationId")
        public var notificationId: String
        @Rest
        public var additional: [String: JSON]

        public init(applicationId: String, subscriptionId: String, publishTime: String, notificationId: String, additional: [String: JSON] = [:]) {
            self.applicationId = applicationId
            self.subscriptionId = subscriptionId
            self.publishTime = publishTime
            self.notificationId = notificationId
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payload: Hashable, Sendable, JSON.Coded {
        @Named("AnyOfferChangedNotification")
        public var anyOfferChangedNotification: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification
        @Rest
        public var additional: [String: JSON]

        public init(anyOfferChangedNotification: Amazon.`Selling Partner`.NotificationContents.AnyOfferChanged.Payload.AnyOfferChangedNotification, additional: [String: JSON] = [:]) {
            self.anyOfferChangedNotification = anyOfferChangedNotification
            self.additional = additional
        }
    }
}
