public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListProjectPurchasesV1Response: Hashable, Sendable, JSON.Coded {
        public var orders: [Deepgram.ListProjectPurchasesV1ResponseOrdersItems]?

        public init(orders: [Deepgram.ListProjectPurchasesV1ResponseOrdersItems]? = nil) {
            self.orders = orders
        }
    }
}
