import Foundation

extension Data {
    @inlinable
    public mutating func append<T>(value: T) {
        Swift.withUnsafeBytes(of: value) {
            self.append(contentsOf: $0)
        }
    }

    @inlinable
    public mutating func appendBigEndian<T: FixedWidthInteger>(_ value: T) {
        var be = value.bigEndian
        Swift.withUnsafeBytes(of: &be) {
            self.append(contentsOf: $0)
        }
    }

    @inlinable
    public mutating func appendLittleEndian<T: FixedWidthInteger>(_ value: T) {
        var le = value.littleEndian
        Swift.withUnsafeBytes(of: &le) {
            self.append(contentsOf: $0)
        }
    }
}

// MARK: - iOS 15 compatibility

extension NSLock {
    /// Drop-in replacement for `NSLocking.withLock(_:)`, which is only
    /// guaranteed on iOS 16+ / macOS 13+. Keeps the code deployable to iOS 15.
    @inline(__always)
    func scrcpyLocked<R>(_ body: () throws -> R) rethrows -> R {
        lock()
        defer { unlock() }
        return try body()
    }
}
