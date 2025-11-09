import Foundation
import AuthenticationServices
import CryptoKit

class GarminManager: ObservableObject {
    @Published var isAuthorized = false
    @Published var accessToken: String?
    @Published var refreshToken: String?
    @Published var activities: [GarminActivity] = []
    
    private let clientId: String
    private let redirectURI = "longevitytracker://oauth/callback"
    private let authURL = "https://connect.garmin.com/oauth-confirm"
    private let tokenURL = "https://connect.garmin.com/oauth-token"
    
    struct GarminActivity: Codable {
        let activityId: Int
        let startTimeLocal: String
        let activityType: String?
        let averageHR: Double?
    }
    
    init(clientId: String) {
        self.clientId = clientId
        loadTokens()
    }
    
    func authorize(presentationContext: ASWebAuthenticationPresentationContextProviding) {
        guard !isAuthorized else { return }
        
        let state = UUID().uuidString
        let codeVerifier = generateCodeVerifier()
        let codeChallenge = generateCodeChallenge(from: codeVerifier)
        
        var components = URLComponents(string: authURL)!
        components.queryItems = [
            URLQueryItem(name: "client_id", value: clientId),
            URLQueryItem(name: "redirect_uri", value: redirectURI),
            URLQueryItem(name: "response_type", value: "code"),
            URLQueryItem(name: "scope", value: "rest"),
            URLQueryItem(name: "state", value: state),
            URLQueryItem(name: "code_challenge", value: codeChallenge),
            URLQueryItem(name: "code_challenge_method", value: "S256")
        ]
        
        guard let authURL = components.url else { return }
        
        let session = ASWebAuthenticationSession(url: authURL, callbackURLScheme: "longevitytracker") { callbackURL, error in
            if let error = error {
                print("OAuth error: \(error)")
                return
            }
            guard let callbackURL = callbackURL,
                  let code = URLComponents(url: callbackURL, resolvingAgainstBaseURL: false)?.queryItems?.first(where: { $0.name == "code" })?.value else { return }
            
            self.exchangeCodeForToken(code: code, verifier: codeVerifier)
        }
        session.presentationContextProvider = presentationContext
        session.start()
    }
    
    private func generateCodeVerifier() -> String {
        let charset = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-._~"
        return String((0..<128).map { _ in charset.randomElement()! })
    }
    
    private func generateCodeChallenge(from verifier: String) -> String {
        guard let data = verifier.data(using: .utf8) else { return verifier }
        let hashed = SHA256.hash(data: data)
        let base64 = Data(hashed).base64EncodedString
            .replacingOccurrences(of: "+", with: "-")
            .replacingOccurrences(of: "/", with: "_")
            .replacingOccurrences(of: "=", with: "")
        return base64
    }
    
    private func exchangeCodeForToken(code: String, verifier: String) {
        var request = URLRequest(url: URL(string: tokenURL)!)
        request.httpMethod = "POST"
        let body = "grant_type=authorization_code&code=\(code)&redirect_uri=\(redirectURI)&client_id=\(clientId)&code_verifier=\(verifier)"
        request.httpBody = body.data(using: .utf8)
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        
        URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                print("Token exchange error: \(error)")
                return
            }
            guard let data = data,
                  let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
                  let accessToken = json["access_token"] as? String,
                  let refreshToken = json["refresh_token"] as? String else { return }
            
            DispatchQueue.main.async {
                self.accessToken = accessToken
                self.refreshToken = refreshToken
                self.isAuthorized = true
                self.saveTokens()
                self.fetchActivities()
            }
        }.resume()
    }
    
    func fetchActivities(limit: Int = 10) {
        guard let token = accessToken else { return }
        let urlString = "https://connect.garmin.com/activitylist-service/activities/search/activities?limit=\(limit)"
        guard let url = URL(string: urlString) else { return }
        var request = URLRequest(url: url)
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        
        URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                print("Fetch activities error: \(error)")
                if (response as? HTTPURLResponse)?.statusCode == 401 {
                    self.refreshAccessToken()
                }
                return
            }
            guard let data = data else { return }
            do {
                let activities = try JSONDecoder().decode([GarminActivity].self, from: data)
                DispatchQueue.main.async {
                    self.activities = activities
                }
            } catch {
                print("Decode error: \(error)")
            }
        }.resume()
    }
    
    private func refreshAccessToken() {
        guard let refreshToken = refreshToken else { return }
        var request = URLRequest(url: URL(string: tokenURL)!)
        request.httpMethod = "POST"
        let body = "grant_type=refresh_token&refresh_token=\(refreshToken)&client_id=\(clientId)"
        request.httpBody = body.data(using: .utf8)
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        
        URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                print("Refresh token error: \(error)")
                return
            }
            guard let data = data,
                  let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
                  let accessToken = json["access_token"] as? String,
                  let newRefreshToken = json["refresh_token"] as? String else { return }
            
            DispatchQueue.main.async {
                self.accessToken = accessToken
                self.refreshToken = newRefreshToken
                self.saveTokens()
                self.fetchActivities()
            }
        }.resume()
    }
    
    private func saveTokens() {
        KeychainHelper.save(key: "garmin_access_token", value: accessToken ?? "")
        KeychainHelper.save(key: "garmin_refresh_token", value: refreshToken ?? "")
    }
    
    private func loadTokens() {
        if let token = KeychainHelper.load(key: "garmin_access_token"),
           !token.isEmpty {
            accessToken = token
            isAuthorized = true
            refreshToken = KeychainHelper.load(key: "garmin_refresh_token")
        }
    }
}

KeychainHelper.swift
import Security

struct KeychainHelper {
    static func save(key: String, value: String) {
        guard let data = value.data(using: .utf8) else { return }
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: key,
            kSecValueData as String: data
        ]
        SecItemDelete(query as CFDictionary)
        SecItemAdd(query as CFDictionary, nil)
    }
    
    static func load(key: String) -> String? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: key,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne
        ]
        var item: CFTypeRef?
        guard SecItemCopyMatching(query as CFDictionary, &item) == errSecSuccess,
              let data = item as? Data,
              let string = String(data: data, encoding: .utf8) else { return nil }
        return string
    }
}

README.md
# LongevityTracker

Standalone iOS app for tracking the 52-week longevity protocol. Deploy from GitHub: clone, open in Xcode, build for iPhone 16.

- Register for Garmin API at developer.garmin.com for client_id.

.gitignore
# Xcode
.DS_Store
*.xcodeproj/project.xcworkspace/xcuserdata/
*.xcodeproj/xcuserdata/
*.xcscmblueprint
*.playground
build/
DerivedData/
*.moved-aside
*.pbxuser
!default.pbxuser
*.mode1v3
!default.mode1v3
*.mode2v3
!default.mode2v3
*.perspectivev3
!default.perspectivev3
xcuserdata/

# Swift Package Manager
.swiftpm/
Package.resolved

# CocoaPods
Pods/
Podfile.lock

# Carthage
Carthage/

# fastlane
fastlane/report.xml
fastlane/Preview.html
fastlane/screenshots
fastlane/test_output

# Other
*.swp
*.rsync
~*
*.bak
*.backup
*.orig
*.patch
*.rej
*.tmp
Thumbs.db
.DS_Store
.Apple*
*.app
*.dSYM
*.framework
*.mode1
*.mode1v3
*.mode2
*.mode2v3
*.moved-aside
*.pbxuser
*.perspective
*.perspectivev3
*~
*.pyc
*.pyo
*.rej
*.xcscmblueprint
*.xccheckout
*.xcodeproj/*
*.xcworkspace/*
 xcuserdata/*
build/
DerivedData/
Pods/
UserInterfaceState.xcuserstate
iOSInjectionProject/
node_modules/
yarn-error.log
*.log

# Temp files
*~
*.swp
*.tmp

# OS X
.DS_Store
.AppleDouble
.LSOverride
Icon

# Directories
_UpgradeReport_Files/
Backup/
ExportOptions.plist
fastlane/
test_output/
