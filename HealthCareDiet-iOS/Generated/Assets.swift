// swiftlint:disable all
// Generated using SwiftGen — https://github.com/SwiftGen/SwiftGen

#if os(macOS)
  import AppKit
#elseif os(iOS)
  import UIKit
#elseif os(tvOS) || os(watchOS)
  import UIKit
#endif
#if canImport(SwiftUI)
  import SwiftUI
#endif

// Deprecated typealiases
@available(*, deprecated, renamed: "ColorAsset.Color", message: "This typealias will be removed in SwiftGen 7.0")
internal typealias AssetColorTypeAlias = ColorAsset.Color
@available(*, deprecated, renamed: "ImageAsset.Image", message: "This typealias will be removed in SwiftGen 7.0")
internal typealias AssetImageTypeAlias = ImageAsset.Image

// swiftlint:disable superfluous_disable_command file_length implicit_return

// MARK: - Asset Catalogs

// swiftlint:disable identifier_name line_length nesting type_body_length type_name
internal enum Asset {
  internal static let accentColor = ColorAsset(name: "AccentColor")
  internal enum Colors {
    internal static let color000000 = ColorAsset(name: "color000000")
    internal static let color101116 = ColorAsset(name: "color101116")
    internal static let color2F3135 = ColorAsset(name: "color2F3135")
    internal static let color2F3F5F = ColorAsset(name: "color2F3F5F")
    internal static let color343434 = ColorAsset(name: "color343434")
    internal static let color37383B = ColorAsset(name: "color37383B")
    internal static let color454855 = ColorAsset(name: "color454855")
    internal static let color4D4F53 = ColorAsset(name: "color4D4F53")
    internal static let color503500 = ColorAsset(name: "color503500")
    internal static let color622800 = ColorAsset(name: "color622800")
    internal static let color6D6E71 = ColorAsset(name: "color6D6E71")
    internal static let color865900 = ColorAsset(name: "color865900")
    internal static let color8E8E8E = ColorAsset(name: "color8E8E8E")
    internal static let color9AA208 = ColorAsset(name: "color9AA208")
    internal static let color9B4000 = ColorAsset(name: "color9B4000")
    internal static let colorAFAFAF = ColorAsset(name: "colorAFAFAF")
    internal static let colorB67900 = ColorAsset(name: "colorB67900")
    internal static let colorC2CB1F = ColorAsset(name: "colorC2CB1F")
    internal static let colorC5C4C4 = ColorAsset(name: "colorC5C4C4")
    internal static let colorC5C8D3 = ColorAsset(name: "colorC5C8D3")
    internal static let colorC95300 = ColorAsset(name: "colorC95300")
    internal static let colorCF8B04 = ColorAsset(name: "colorCF8B04")
    internal static let colorD0D0D0 = ColorAsset(name: "colorD0D0D0")
    internal static let colorD3D6DE = ColorAsset(name: "colorD3D6DE")
    internal static let colorDFDFDF = ColorAsset(name: "colorDFDFDF")
    internal static let colorE1E3EA = ColorAsset(name: "colorE1E3EA")
    internal static let colorE32502 = ColorAsset(name: "colorE32502")
    internal static let colorE55E00 = ColorAsset(name: "colorE55E00")
    internal static let colorE6A015 = ColorAsset(name: "colorE6A015")
    internal static let colorEAEAEA = ColorAsset(name: "colorEAEAEA")
    internal static let colorF3F4F7 = ColorAsset(name: "colorF3F4F7")
    internal static let colorF44120 = ColorAsset(name: "colorF44120")
    internal static let colorF4741A = ColorAsset(name: "colorF4741A")
    internal static let colorF4F4F4 = ColorAsset(name: "colorF4F4F4")
    internal static let colorF58232 = ColorAsset(name: "colorF58232")
    internal static let colorF7F7F7 = ColorAsset(name: "colorF7F7F7")
    internal static let colorF8C051 = ColorAsset(name: "colorF8C051")
    internal static let colorF8CB73 = ColorAsset(name: "colorF8CB73")
    internal static let colorFADFAA = ColorAsset(name: "colorFADFAA")
    internal static let colorFD9248 = ColorAsset(name: "colorFD9248")
    internal static let colorFDB933 = ColorAsset(name: "colorFDB933")
    internal static let colorFDF5E6 = ColorAsset(name: "colorFDF5E6")
    internal static let colorFF0000 = ColorAsset(name: "colorFF0000")
    internal static let colorFFA262 = ColorAsset(name: "colorFFA262")
    internal static let colorFFB887 = ColorAsset(name: "colorFFB887")
    internal static let colorFFCAA5 = ColorAsset(name: "colorFFCAA5")
    internal static let colorFFE4D2 = ColorAsset(name: "colorFFE4D2")
    internal static let colorFFFFFF = ColorAsset(name: "colorFFFFFF")
  }
  internal enum Icons {
    internal static let icArrowBack = ImageAsset(name: "icArrowBack")
    internal static let icChecked = ImageAsset(name: "icChecked")
    internal static let icCheckedDisable = ImageAsset(name: "icCheckedDisable")
    internal static let icCheckedSmall = ImageAsset(name: "icCheckedSmall")
    internal static let icCheckedSmallDisable = ImageAsset(name: "icCheckedSmallDisable")
    internal static let icClear = ImageAsset(name: "icClear")
    internal static let icClose = ImageAsset(name: "icClose")
    internal static let icKakao = ImageAsset(name: "icKakao")
    internal static let icLoading = ImageAsset(name: "icLoading")
    internal static let icLoadingBlack = ImageAsset(name: "icLoadingBlack")
    internal static let icMinus = ImageAsset(name: "icMinus")
    internal static let icNaver = ImageAsset(name: "icNaver")
    internal static let icPlus = ImageAsset(name: "icPlus")
    internal static let icRadioDefault = ImageAsset(name: "icRadioDefault")
    internal static let icRadioDefaultDisable = ImageAsset(name: "icRadioDefaultDisable")
    internal static let icRadioSelect = ImageAsset(name: "icRadioSelect")
    internal static let icRadioSelectDisable = ImageAsset(name: "icRadioSelectDisable")
    internal static let icRadioSmallDefault = ImageAsset(name: "icRadioSmallDefault")
    internal static let icRadioSmallDefaultDisable = ImageAsset(name: "icRadioSmallDefaultDisable")
    internal static let icRadioSmallSelect = ImageAsset(name: "icRadioSmallSelect")
    internal static let icRadioSmallSelectDisable = ImageAsset(name: "icRadioSmallSelectDisable")
    internal static let icUnCheck = ImageAsset(name: "icUnCheck")
    internal static let icUnCheckBoxDisable = ImageAsset(name: "icUnCheckBoxDisable")
    internal static let icUnCheckSmall = ImageAsset(name: "icUnCheckSmall")
    internal static let icUnCheckSmallDisable = ImageAsset(name: "icUnCheckSmallDisable")
  }
  internal enum Images {
    internal enum Booking {
      internal static let imgBimbap = ImageAsset(name: "imgBimbap")
      internal static let imgBulgogi = ImageAsset(name: "imgBulgogi")
      internal static let imgDoenjangGuk = ImageAsset(name: "imgDoenjangGuk")
      internal static let imgKimbap = ImageAsset(name: "imgKimbap")
      internal static let imgKimchiJiigae = ImageAsset(name: "imgKimchiJiigae")
      internal static let imgSamgyeopsal = ImageAsset(name: "imgSamgyeopsal")
    }
    internal static let imgLogo = ImageAsset(name: "imgLogo")
    internal static let imgSplash = ImageAsset(name: "imgSplash")
  }
  internal static let test = ImageAsset(name: "test")
}
// swiftlint:enable identifier_name line_length nesting type_body_length type_name

// MARK: - Implementation Details

internal final class ColorAsset {
  internal fileprivate(set) var name: String

  #if os(macOS)
  internal typealias Color = NSColor
  #elseif os(iOS) || os(tvOS) || os(watchOS)
  internal typealias Color = UIColor
  #endif

  @available(iOS 11.0, tvOS 11.0, watchOS 4.0, macOS 10.13, *)
  internal private(set) lazy var color: Color = {
    guard let color = Color(asset: self) else {
      fatalError("Unable to load color asset named \(name).")
    }
    return color
  }()

  #if os(iOS) || os(tvOS)
  @available(iOS 11.0, tvOS 11.0, *)
  internal func color(compatibleWith traitCollection: UITraitCollection) -> Color {
    let bundle = BundleToken.bundle
    guard let color = Color(named: name, in: bundle, compatibleWith: traitCollection) else {
      fatalError("Unable to load color asset named \(name).")
    }
    return color
  }
  #endif

  #if canImport(SwiftUI)
  @available(iOS 13.0, tvOS 13.0, watchOS 6.0, macOS 10.15, *)
  internal private(set) lazy var swiftUIColor: SwiftUI.Color = {
    SwiftUI.Color(asset: self)
  }()
  #endif

  fileprivate init(name: String) {
    self.name = name
  }
}

internal extension ColorAsset.Color {
  @available(iOS 11.0, tvOS 11.0, watchOS 4.0, macOS 10.13, *)
  convenience init?(asset: ColorAsset) {
    let bundle = BundleToken.bundle
    #if os(iOS) || os(tvOS)
    self.init(named: asset.name, in: bundle, compatibleWith: nil)
    #elseif os(macOS)
    self.init(named: NSColor.Name(asset.name), bundle: bundle)
    #elseif os(watchOS)
    self.init(named: asset.name)
    #endif
  }
}

#if canImport(SwiftUI)
@available(iOS 13.0, tvOS 13.0, watchOS 6.0, macOS 10.15, *)
internal extension SwiftUI.Color {
  init(asset: ColorAsset) {
    let bundle = BundleToken.bundle
    self.init(asset.name, bundle: bundle)
  }
}
#endif

internal struct ImageAsset {
  internal fileprivate(set) var name: String

  #if os(macOS)
  internal typealias Image = NSImage
  #elseif os(iOS) || os(tvOS) || os(watchOS)
  internal typealias Image = UIImage
  #endif

  @available(iOS 8.0, tvOS 9.0, watchOS 2.0, macOS 10.7, *)
  internal var image: Image {
    let bundle = BundleToken.bundle
    #if os(iOS) || os(tvOS)
    let image = Image(named: name, in: bundle, compatibleWith: nil)
    #elseif os(macOS)
    let name = NSImage.Name(self.name)
    let image = (bundle == .main) ? NSImage(named: name) : bundle.image(forResource: name)
    #elseif os(watchOS)
    let image = Image(named: name)
    #endif
    guard let result = image else {
      fatalError("Unable to load image asset named \(name).")
    }
    return result
  }

  #if os(iOS) || os(tvOS)
  @available(iOS 8.0, tvOS 9.0, *)
  internal func image(compatibleWith traitCollection: UITraitCollection) -> Image {
    let bundle = BundleToken.bundle
    guard let result = Image(named: name, in: bundle, compatibleWith: traitCollection) else {
      fatalError("Unable to load image asset named \(name).")
    }
    return result
  }
  #endif

  #if canImport(SwiftUI)
  @available(iOS 13.0, tvOS 13.0, watchOS 6.0, macOS 10.15, *)
  internal var swiftUIImage: SwiftUI.Image {
    SwiftUI.Image(asset: self)
  }
  #endif
}

internal extension ImageAsset.Image {
  @available(iOS 8.0, tvOS 9.0, watchOS 2.0, *)
  @available(macOS, deprecated,
    message: "This initializer is unsafe on macOS, please use the ImageAsset.image property")
  convenience init?(asset: ImageAsset) {
    #if os(iOS) || os(tvOS)
    let bundle = BundleToken.bundle
    self.init(named: asset.name, in: bundle, compatibleWith: nil)
    #elseif os(macOS)
    self.init(named: NSImage.Name(asset.name))
    #elseif os(watchOS)
    self.init(named: asset.name)
    #endif
  }
}

#if canImport(SwiftUI)
@available(iOS 13.0, tvOS 13.0, watchOS 6.0, macOS 10.15, *)
internal extension SwiftUI.Image {
  init(asset: ImageAsset) {
    let bundle = BundleToken.bundle
    self.init(asset.name, bundle: bundle)
  }

  init(asset: ImageAsset, label: Text) {
    let bundle = BundleToken.bundle
    self.init(asset.name, bundle: bundle, label: label)
  }

  init(decorative asset: ImageAsset) {
    let bundle = BundleToken.bundle
    self.init(decorative: asset.name, bundle: bundle)
  }
}
#endif

// swiftlint:disable convenience_type
private final class BundleToken {
  static let bundle: Bundle = {
    #if SWIFT_PACKAGE
    return Bundle.module
    #else
    return Bundle(for: BundleToken.self)
    #endif
  }()
}
// swiftlint:enable convenience_type
