public import JSON
public import JSON_Macros

extension Deepgram {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingBreakdownV1ResponseResolution: Hashable, Sendable, JSON.Coded {
        public var units: String
        public var amount: Double

        public init(units: String, amount: Double) {
            self.units = units
            self.amount = amount
        }
    }
}
