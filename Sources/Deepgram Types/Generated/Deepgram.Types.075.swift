public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListProjectBalancesV1ResponseBalancesItems: Hashable, Sendable, JSON.Coded {
        public var balanceId: String?
        public var amount: Double?
        public var units: String?
        public var purchaseOrderId: String?

        public init(balanceId: String? = nil, amount: Double? = nil, units: String? = nil, purchaseOrderId: String? = nil) {
            self.balanceId = balanceId
            self.amount = amount
            self.units = units
            self.purchaseOrderId = purchaseOrderId
        }
    }
}
