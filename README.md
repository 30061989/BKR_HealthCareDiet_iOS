# HealthCareDiet iOS

iOS application for healthcare and diet management, developed with SwiftUI using MVVM-Combine architecture.

## Technical Requirements

- **Xcode**: 16.2+
- **Swift**: 5.0+
- **Target iOS**: 16.0+
- **UI Framework**: SwiftUI
- **macOS**: 14.0+ (for development)

## Project Architecture

The project uses the **MVVM-Combine (Model - View - ViewModel)** pattern:

- **Model**: Defines data, API request/response models
- **View**: User interface (SwiftUI View)
- **ViewModel**: Handles logic, state, data binding between Model and View
- **Combine**: Enables reactive data binding from ViewModel to View, automatically updating UI when ViewModel state changes

### Benefits of this architecture:
- **Clear separation**: Business logic is separated from UI
- **Testable**: ViewModel can be tested independently
- **Reactive**: UI automatically updates when data changes
- **Maintainable**: Code is easy to maintain and extend

## Libraries Used

- **Resolver** ([github.com/hmlongco/Resolver](https://github.com/hmlongco/Resolver)): Dependency Injection library that helps manage and inject dependencies flexibly and easily
- **Kingfisher** ([github.com/onevcat/Kingfisher](https://github.com/onevcat/Kingfisher)): Library that supports efficient image loading and caching for SwiftUI/iOS
- **SwiftLint** ([github.com/realm/SwiftLint](https://github.com/realm/SwiftLint)): A coding style checker and linting tool for Swift, making the codebase consistent and easy to maintain
- **SwiftGen** ([github.com/SwiftGen/SwiftGen](https://github.com/SwiftGen/SwiftGen)): A code generation tool that creates type-safe Swift code for your project's assets (like images, colors, and strings), eliminating stringly-typed errors

### Library Installation:
The project uses Swift Package Manager to manage dependencies. Libraries will be automatically downloaded when building the project.

## Project Structure

```
brycensolution_ios/
├── .swiftlint.yml                       # SwiftLint configuration file
├── swiftgen.yml                         # SwiftGen configuration file
├── HealthCareDiet_iOS.xcodeproj/        # Xcode project configuration file
│   └── ...
├── HealthCareDiet-iOS/                  # Main directory containing application source code
│   ├── App/                             # App initialization, entry point, root view model
│   │   ├── AppViewModel.swift
│   │   ├── HealthCareDietApp.swift
│   │   ├── RootView.swift
│   │   └── Environment/                 # Dependency injection
│   ├── Core/                            # Core components, utilities, network, router
│   │   ├── Base/                        # BaseView, BaseViewModel, AlertModel, ViewState
│   │   ├── Network/                     # Network handling, endpoints, errors, tokens, services
│   │   ├── Router/                      # General app routing
│   │   └── Utilities/                   # Constants, extensions, loggers
│   ├── Generated/                       # Auto-generated files (multilingual, colors, images)
│   ├── Preview Content/                 # Preview Resources for SwiftUI
│   ├── Remote/                          # Models for request/response and API service calls
│   │   ├── Requests/                    # Request definitions
│   │   ├── Responses/                   # Response definitions
│   │   └── Service/                     # API service calls
│   ├── Resources/                       # Static resources: images, localization
│   │   ├── Assets.xcassets/             # Images, icons
│   │   └── *.lproj/                     # Multilingual files
│   ├── Screens/                         # Main app screens
│   │   ├── Auth/                        # Login, register
│   │   ├── Home/                        # Home screen
│   │   ├── Profile/                     # Profile screen
│   │   ├── Splash/                      # Splash screen
│   │   └── Webview/                     # WebView and related components
│   └── ShareUI/                         # Shared UI components
│       ├── Components/                  # CustomButton, CachedImageView, ToastView
│       └── Dialogs/                     # AlertDialog
├── Package.swift                        # Swift Package Manager configuration file
└── README.md                           # This guide file
```

## Main Directory Description

- **App/**: Application initialization, entry point, general view model
- **Core/**: Contains core components such as base view, network, router, utilities
- **Generated/**: Contains SwiftGen auto-generated files for type-safe access to assets and localized strings
- **Remote/**: Defines request/response models and API service calls
- **Resources/**: Static resources such as images, icons, multilingual files
- **Screens/**: Contains main application screens (Auth, Home, Profile, Splash, Webview)
- **ShareUI/**: UI components shared throughout the app

## Configuration Guide

### Environment Configuration

The project uses `.xcconfig` files to manage different build configurations and environments. These files are located in `Resources/Config/` folder.

#### Available Configurations

**Development Environment (`Dev.xcconfig`)**
```xcconfig
BASE_URL = 14.47.160.163:8000
API_VERSION = v1
ENVIROMENT = Dev
```

**Production Environment (`Product.xcconfig`)**
```xcconfig
BASE_URL = ""
API_VERSION = v1
ENVIROMENT = Product
```

#### Configuration Details

- **BASE_URL**: The base URL for API endpoints
  - Development: Points to development server
  - Production: Currently empty (needs to be configured)
- **API_VERSION**: API version used across all environments
- **ENVIROMENT**: Environment identifier for debugging and logging

#### How to Use

1. **Switch between environments**:
   - In Xcode, select the target
   - Go to Build Settings
   - Change the Configuration to either "Debug" or "Release" 

2. **Configure Production URL**:
   - Edit `Product.xcconfig` file
   - Set the `BASE_URL` to your production server URL
   - Example: `BASE_URL = https://your-production-server.com`

3. **Add new environment**:
   - Create a new `.xcconfig` file in `Resources/Config/`
   - Add it to the Xcode project
   - Configure it in Build Settings

#### Important Notes

- Always test both Development and Production configurations before releasing
- Ensure production BASE_URL is properly configured
- Environment variables are accessible in Swift code through `Bundle.main.object(forInfoDictionaryKey:)`

#### SwiftLint Configuration
The project is configured with SwiftLint using `.swiftlint.yml` file. To run SwiftLint:
```bash
swiftlint
```

#### SwiftGen Configuration
The project uses SwiftGen to generate type-safe code for assets and localized strings. To run SwiftGen:
```bash
swiftgen
```

#### Generated Files

The `Generated/` folder contains auto-generated Swift files:

- **Assets.swift**: Type-safe access to images and colors from `Assets.xcassets`
  - `ColorAsset` enum for colors
  - `ImageAsset` enum for images
  - SwiftUI and UIKit support

- **Strings.swift**: Type-safe access to localized strings from `*.lproj` files
  - `Localizable` enum with string keys
  - Multi-language support (English, Korean, Chinese)
  - Fallback values for missing translations

#### Usage Examples

**Using Assets:**
```swift
// Colors
let primaryColor = Asset.Colors.colorF58232.swiftUIColor

// Images
let splashImage = Asset.Images.imgSplash.swiftUIImage
```

**Using Localized Strings:**
```swift
// Localized strings
let emailLabel = Localizable.email
let passwordPlaceholder = Localizable.enterPasswrd
```

#### Important Notes

- **Do not edit** files in `Generated/` folder manually
- Regenerate files when adding new assets or strings:
  ```bash
  swiftgen
  ```
- Configuration is defined in `swiftgen.yml`
- Files are automatically generated from:
  - `Resources/Assets.xcassets` → `Assets.swift`
  - `Resources/*.lproj/Localizable.strings` → `Strings.swift`

#### Debugging
- Use Xcode Debugger for debugging
- Check Console logs in Xcode
- Use Network Inspector to debug API calls

## MVVM Implementation Guide

This section explains how to implement the MVVM pattern in this project using the SplashView as an example.

### Project Structure Pattern

Each screen follows this structure:
```
Screens/
├── ScreenName/
│   ├── View/
│   │   └── ScreenNameView.swift
│   ├── ViewModel/
│   │   └── ScreenNameViewModel.swift
│   └── Router/
│       └── ScreenNameRouter.swift
```

### 1. View Implementation

**SplashView.swift** - SwiftUI View with dependency injection:

```swift
import SwiftUI
import Resolver

public struct SplashView: View {
    @InjectedObject private var viewModel: SplashViewModel
    
    public var body: some View {
        VStack {
            Asset.Images.imgSplash.swiftUIImage
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 131, height: 77)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Asset.Colors.primaryBgColor.swiftUIColor)
        .onAppear {
            // Handle view lifecycle
        }
    }
}
```

**Key Points:**

  - Use `@InjectedObject` for ViewModel injection
  - Use generated assets: `Asset.Images.*` and `Asset.Colors.*`
  - Wrap complex views in `BaseView` for loading/alert states
  - Handle view lifecycle in `onAppear`

### 2. ViewModel Implementation

**SplashViewModel.swift** - Business logic and state management:

```swift
import SwiftUI
import Resolver

public final class SplashViewModel: BaseViewModel {
    @Injected var loginService: LoginServiceProtocol
    @Injected var tokenManager: TokenManagerProtocol
    
    // Business logic methods
    func checkLogin() -> Bool {
        let accessToken = tokenManager.getAccessToken()
        let refreshToken = tokenManager.getRefeshToken()
        guard let accessToken = accessToken, let refreshToken = refreshToken else {
            return false
        }
        return !accessToken.isEmpty && !refreshToken.isEmpty
    }
    
    func doRefreshToken(completion: @escaping (Bool) -> Void) {
        Task {
            do {
                // Async operations
                let result = try await loginService.refreshTokenCheck(...)
                completion(result.data?.isRefreshToken ?? false)
            } catch {
                completion(false)
            }
        }
    }
}
```

**Key Points:**

  - Inherit from `BaseViewModel` for common functionality
  - Use `@Injected` for service dependencies
  - Use `@Published` for reactive properties
  - Handle async operations with `Task` and `async/await`
  - Use `completion` closures for callback-based operations

### 3. Service Implementation

**LoginService.swift** - API and business services:

```swift
import Foundation
import Resolver

// MARK: - Protocol
public protocol LoginServiceProtocol {
    func login(userName: String, password: String) async throws -> UserModel
    func refreshTokenCheck(refreshToken: String, accessToken: String?) async throws -> RefreshTokenCheckResponse
}

// MARK: - Implementation
public final class LoginServiceImpl: LoginServiceProtocol {
    private let networkService: NetworkServiceProtocol
    
    init(networkService: NetworkServiceProtocol = Resolver.resolve()) {
        self.networkService = networkService
    }
    
    public func login(userName: String, password: String) async throws -> UserModel {
        let request = LoginRequest(username: userName, password: password)
        let builder = try URLRequestBuilder.post(AuthEndpoints.login, requiresAuth: false)
            .withBody(request)
        
        let response: UserModel = try await networkService.request(builder)
        return response
    }
}
```

**Key Points:**

  - Define protocol first, then implementation
  - Use dependency injection for dependencies
  - Use `async/await` for network calls
  - Use `URLRequestBuilder` for API requests

### 4. Dependency Injection Setup

**App+Inject.swift** - Register all dependencies:

```swift
public extension Resolver {
    static func registerAllServices() {
        // Services
        register { LoginServiceImpl(networkService: Resolver.resolve()) as LoginServiceProtocol }
        
        // ViewModels
        register { SplashViewModel() }
        
        // Routers
        register { SplashRouter() as SplashRouterProtocol }
    }
}
```

### 5. Creating a New Screen

To create a new screen following this pattern:

1. **Create ViewModel:**
   ```swift
   public final class NewScreenViewModel: BaseViewModel {
       @Injected var someService: SomeServiceProtocol
       @Published var someProperty: String = ""
       
       func doSomething() {
           // Business logic
       }
   }
   ```

2. **Create View:**
   ```swift
   public struct NewScreenView: View {
       @InjectedObject private var viewModel: NewScreenViewModel
       
       public var body: some View {
           BaseView(state: viewModel.viewState) {
               // UI content
           }
       }
   }
   ```

3. **Register in App+Inject.swift:**
   ```swift
   register { NewScreenViewModel() }
   ```

### 6. Best Practices

- **Always use protocols** for services to enable testing
- **Use `@InjectedObject`** for ViewModels in Views
- **Use `@Injected`** for services in ViewModels
- **Inherit from `BaseViewModel`** for common functionality
- **Use `BaseView`** wrapper for loading/alert states
- **Handle async operations** with `Task` and `async/await`
- **Use generated assets** for type-safe access

## Installation and Setup Guide

### Step 1: Development Environment Setup

1. **Install Xcode**:
   - Download and install Xcode 16.2 or later from the App Store
   - Open Xcode and accept the terms of service

2. **Install Command Line Tools**:
   ```bash
   xcode-select --install
   ```

3. **Install SwiftLint** (optional):
   ```bash
   brew install swiftlint
   ```

4. **Install SwiftGen** (optional):
   ```bash
   brew install swiftgen
   ```

### Step 2: Clone and Setup Project

1. **Clone repository**:
   ```bash
   git clone <repository-url>
   cd brycensolution_ios
   ```

2. **Open project**:
   - Open `HealthCareDiet_iOS.xcodeproj` with Xcode 16.2+
   - Or run command: `open HealthCareDiet_iOS.xcodeproj`

### Step 3: Project Configuration

1. **Select target**:
   - Select `HealthCareDiet-iOS` target in Xcode
   - Choose your development team in Signing & Capabilities

2. **Configure Bundle Identifier**:
   - Change Bundle Identifier to match your team
   - Configure Provisioning Profile if needed

3. **Configure API endpoints** (if needed):
   - Check `APIEndpoints.swift` file in `Core/Network/Endpoints/`
   - Update base URL and endpoints as needed

4. **Configure Environment**:
   - The project uses `.xcconfig` files for environment configuration
   - Check `Resources/Config/` folder for environment settings
   - See [Environment Configuration](#environment-configuration) section above for details

### Step 4: Build and Run

1. **Build project**:
   - Press `Cmd + B` to build the project
   - Check for no build errors

2. **Run on simulator**:
   - Select iOS 16.0+ simulator from the list
   - Press `Cmd + R` to run the application

3. **Run on real device**:
   - Connect iPhone/iPad to Mac
   - Select device from the list
   - Press `Cmd + R` to run the application


## Troubleshooting

### Common Issues:

1. **Build failed - Missing dependencies**:
   - Ensure stable internet connection
   - Clear DerivedData: `rm -rf ~/Library/Developer/Xcode/DerivedData`
   - Clean build folder: `Cmd + Shift + K`

2. **Signing issues**:
   - Check Apple Developer Account
   - Update Provisioning Profile
   - Change Bundle Identifier

3. **Simulator issues**:
   - Reset simulator: Device > Erase All Content and Settings
   - Restart Xcode

4. **SwiftLint errors**:
   - Run `swiftlint --fix` to automatically fix some errors
   - Check `.swiftlint.yml` file to understand the rules
