import UIKit

class LoginViewController: UIViewController {

    @IBOutlet weak var loginTextField: UITextField!
    @IBOutlet weak var passwordTextField: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        if UserDefaultsManager.shared.isLoggedIn() {
            goToBooks()
        }
    }
    
    @IBAction func loginTapped(_ sender: UIButton) {
        guard let login = loginTextField.text, !login.isEmpty,
              let password = passwordTextField.text, !password.isEmpty else {
            showAlert("Fill all fields")
            return
        }
        
        UserDefaultsManager.shared.saveLogin(login)
        UserDefaultsManager.shared.savePassword(password)
        goToBooks()
    }
    
    func goToBooks() {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        if let vc = storyboard.instantiateViewController(withIdentifier: "BooksViewController") as? BooksViewController {
            navigationController?.pushViewController(vc, animated: true)
        }
    }
    
    func showAlert(_ message: String) {
        let alert = UIAlertController(title: nil, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
