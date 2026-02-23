import UIKit

class RegisterViewController: UIViewController {
    private let titleLabel = UILabel()
    private let emailField = UITextField()
    private let passwordField = UITextField()
    private let passwordFieldRepeat = UITextField()
    private let actionButton = UIButton()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }

    private func setupUI() {
        view.backgroundColor = .white
        title = "New user"

        emailField.placeholder = "Username"
        emailField.borderStyle = .roundedRect

        passwordField.placeholder = "Password"
        passwordField.borderStyle = .roundedRect
        passwordField.isSecureTextEntry = true

        passwordFieldRepeat.placeholder = "Repeat password"
        passwordFieldRepeat.borderStyle = .roundedRect
        passwordFieldRepeat.isSecureTextEntry = true
        
        actionButton.setTitle("Sign Up", for: .normal)
        actionButton.backgroundColor = .black
        actionButton.setTitleColor(.white, for: .normal)
        actionButton.layer.cornerRadius = 28
        actionButton.addTarget(self, action: #selector(signUpTapped), for: .touchUpInside)

        let stack = UIStackView(arrangedSubviews: [
            titleLabel,
            emailField,
            passwordField,
            passwordFieldRepeat
        ])
        stack.axis = .vertical
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false

        actionButton.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(stack)
        view.addSubview(actionButton)

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),

            actionButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            actionButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),
            actionButton.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -58),
            actionButton.heightAnchor.constraint(equalToConstant: 56)
        ])
    }
    
    @objc private func signUpTapped() {
        let tabBar = MainTabBarController()
        tabBar.modalPresentationStyle = .fullScreen
        present(tabBar, animated: true)
    }
}
