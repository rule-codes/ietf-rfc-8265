public import IETF_RFC_8264
internal import Unicode_Normalization

extension IETF.RFC.`8265` {

    @frozen public struct OpaqueString: Sendable, Hashable {

        public let value: String

        public init(_ string: String) throws(IETF.RFC.`8265`.Error) {
            guard !string.isEmpty else { throw .empty }
            guard !Self.isPrintableASCII(string) else {
                self.value = string
                return
            }
            var view = String.UnicodeScalarView()
            view.append(contentsOf: try Self.enforce(string))
            self.value = String(view)
        }
    }
}

extension IETF.RFC.`8265`.OpaqueString {

    static func isPrintableASCII(_ string: String) -> Bool {
        string.utf8.allSatisfy { (0x20...0x7E).contains($0) }
    }

    static func enforce(_ string: String) throws(IETF.RFC.`8265`.Error) -> [Unicode.Scalar] {
        var scalars = Array(string.unicodeScalars)
        try freeform(scalars)
        for index in scalars.indices where scalars[index].properties.generalCategory == .spaceSeparator {
            scalars[index] = " "
        }
        let normalized = Unicode.Normalization.Form.c.normalize(scalars)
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
