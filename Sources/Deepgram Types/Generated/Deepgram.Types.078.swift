public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListProjectPurchasesV1ResponseOrdersItems: Hashable, Sendable, JSON.Coded {
        public var orderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var amount: String?
        public var units: String?
        public var orderType: String?

        public init(
            orderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            amount: String? = nil,
            units: String? = nil,
            orderType: String? = nil
        ) {
            self.orderId = orderId
            self.expiration = expiration
            self.created = created
            self.amount = amount
            self.units = units
            self.orderType = orderType
        }
    }
}
