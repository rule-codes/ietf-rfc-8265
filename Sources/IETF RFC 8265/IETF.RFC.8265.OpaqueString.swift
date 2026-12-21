public import IETF_RFC_8264
internal import Unicode_Normalization

extension IETF.RFC.`8265` {

    @frozen public struct OpaqueString: Sendable, Hashable {

        public let value: String

        public init(_ string: String) throws(IETF.RFC.`8265`.Error) {
            let scalars = try Self.enforce(string)
            guard !scalars.isEmpty else { throw .empty }
            var view = String.UnicodeScalarView()
            view.append(contentsOf: scalars)
            self.value = String(view)
        }
    }
}

extension IETF.RFC.`8265`.OpaqueString {

    static func enforce(_ string: String) throws(IETF.RFC.`8265`.Error) -> [Unicode.Scalar] {
        let input = Array(string.unicodeScalars)
        try freeform(input)
        let mapped = input.map { $0.properties.generalCategory == .spaceSeparator ? " " : $0 }
        let normalized = Unicode.Normalization.Form.c.normalize(mapped)
        try freeform(normalized)
        return normalized
    }

    static func freeform(_ scalars: [Unicode.Scalar]) throws(IETF.RFC.`8265`.Error) {
        do {
            _ = try IETF.RFC.`8264`.Freeform(scalars)
        } catch {
            throw .freeform(error)
        }
    }
}

extension IETF.RFC.`8265`.OpaqueString {

    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.value.utf8.elementsEqual(rhs.value.utf8)
    }

    public func hash(into hasher: inout Hasher) {
        for byte in value.utf8 { hasher.combine(byte) }
    }
}
