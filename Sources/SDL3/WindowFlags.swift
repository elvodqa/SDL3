@_exported import CSDL3

public struct WindowFlags: OptionSet, Sendable {
    public let rawValue: UInt64

    public init(rawValue: UInt64) {
        self.rawValue = rawValue
    }

    public static let fullscreen  = Self(rawValue: 0x0000000000000001)
    public static let hidden      = Self(rawValue: 0x0000000000000008)
    public static let borderless  = Self(rawValue: 0x0000000000000010)
    public static let resizable   = Self(rawValue: 0x0000000000000020)
    public static let minimized   = Self(rawValue: 0x0000000000000040)
    public static let maximized   = Self(rawValue: 0x0000000000000080)
    public static let alwaysOnTop = Self(rawValue: 0x0000000000000800)
}

extension WindowFlags {
    public var sdl: SDL_WindowFlags {
        SDL_WindowFlags(rawValue)
    }
}
