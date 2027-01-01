public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingEvent: Hashable, Sendable, JSON.Coded {
        @Named("eventDate")
        public var eventDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("eventAddress")
        public var eventAddress: Amazon.`Selling Partner`.FulfillmentOutboundV2020.TrackingAddress
        @Named("eventCode")
        public var eventCode: Amazon.`Selling Partner`.FulfillmentOutboundV2020.TrackingEvent.EventCode
        @Named("eventDescription")
        public var eventDescription: String

        public init(
            eventDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            eventAddress: Amazon.`Selling Partner`.FulfillmentOutboundV2020.TrackingAddress,
            eventCode: Amazon.`Selling Partner`.FulfillmentOutboundV2020.TrackingEvent.EventCode,
            eventDescription: String
        ) {
            self.eventDate = eventDate
            self.eventAddress = eventAddress
            self.eventCode = eventCode
            self.eventDescription = eventDescription
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.TrackingEvent.EventCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EVENT_101": .event101
            case "EVENT_102": .event102
            case "EVENT_201": .event201
            case "EVENT_202": .event202
            case "EVENT_203": .event203
            case "EVENT_204": .event204
            case "EVENT_205": .event205
            case "EVENT_206": .event206
            case "EVENT_301": .event301
            case "EVENT_302": .event302
            case "EVENT_304": .event304
            case "EVENT_306": .event306
            case "EVENT_307": .event307
            case "EVENT_308": .event308
            case "EVENT_309": .event309
            case "EVENT_401": .event401
            case "EVENT_402": .event402
            case "EVENT_403": .event403
            case "EVENT_404": .event404
            case "EVENT_405": .event405
            case "EVENT_406": .event406
            case "EVENT_407": .event407
            case "EVENT_408": .event408
            case "EVENT_409": .event409
            case "EVENT_411": .event411
            case "EVENT_412": .event412
            case "EVENT_413": .event413
            case "EVENT_414": .event414
            case "EVENT_415": .event415
            case "EVENT_416": .event416
            case "EVENT_417": .event417
            case "EVENT_418": .event418
            case "EVENT_419": .event419
            case "EVENT_801": .event801
            case "EVENT_804": .event804
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .event101: "EVENT_101"
        case .event102: "EVENT_102"
        case .event201: "EVENT_201"
        case .event202: "EVENT_202"
        case .event203: "EVENT_203"
        case .event204: "EVENT_204"
        case .event205: "EVENT_205"
        case .event206: "EVENT_206"
        case .event301: "EVENT_301"
        case .event302: "EVENT_302"
        case .event304: "EVENT_304"
        case .event306: "EVENT_306"
        case .event307: "EVENT_307"
        case .event308: "EVENT_308"
        case .event309: "EVENT_309"
        case .event401: "EVENT_401"
        case .event402: "EVENT_402"
        case .event403: "EVENT_403"
        case .event404: "EVENT_404"
        case .event405: "EVENT_405"
        case .event406: "EVENT_406"
        case .event407: "EVENT_407"
        case .event408: "EVENT_408"
        case .event409: "EVENT_409"
        case .event411: "EVENT_411"
        case .event412: "EVENT_412"
        case .event413: "EVENT_413"
        case .event414: "EVENT_414"
        case .event415: "EVENT_415"
        case .event416: "EVENT_416"
        case .event417: "EVENT_417"
        case .event418: "EVENT_418"
        case .event419: "EVENT_419"
        case .event801: "EVENT_801"
        case .event804: "EVENT_804"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.TrackingEvent {
    public enum EventCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case event101
        case event102
        case event201
        case event202
        case event203
        case event204
        case event205
        case event206
        case event301
        case event302
        case event304
        case event306
        case event307
        case event308
        case event309
        case event401
        case event402
        case event403
        case event404
        case event405
        case event406
        case event407
        case event408
        case event409
        case event411
        case event412
        case event413
        case event414
        case event415
        case event416
        case event417
        case event418
        case event419
        case event801
        case event804
        case other(String)
    }
}
