import Foundation

class UserDefaultsManager {
    
    static let shared = UserDefaultsManager()
    private let defaults = UserDefaults.standard
    
    func saveLogin(_ login: String) {
        defaults.set(login, forKey: "userLogin")
    }
    
    func getLogin() -> String? {
        return defaults.string(forKey: "userLogin")
    }
    
    func savePassword(_ password: String) {
        defaults.set(password, forKey: "userPassword")
    }
    
    func getPassword() -> String? {
        return defaults.string(forKey: "userPassword")
    }
    
    func isLoggedIn() -> Bool {
        return getLogin() != nil
    }
    
    func logout() {
        defaults.removeObject(forKey: "userLogin")
        defaults.removeObject(forKey: "userPassword")
    }
}
