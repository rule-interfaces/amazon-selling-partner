public import JSON

extension Amazon.`Selling Partner`.NotificationContents {
    public enum B2bAnyOfferChanged: Hashable, Sendable, JSON.Coded {
        case other(JSON)
    }
}

extension Amazon.`Selling Partner`.NotificationContents.B2bAnyOfferChanged {
    public static var coder: Amazon.`Selling Partner`.NotificationContents.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .other(let value): value
                }
            }
        )
    }
}
