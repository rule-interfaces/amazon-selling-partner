public import Amazon
public import Coder
public import Decimal
public import IETF_RFC_9110

extension Amazon.SellingPartner {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(IETF.RFC.`9110`.Status, reasons: [Reason], limit: Coder.Text<Decimal.Format128>?, request: String?)
        case unreachable
        case unreadable
    }
}
