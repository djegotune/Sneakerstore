import UIKit

class WelcomeViewController: UIViewController {
    private let backgroundImageView = UIImageView()
    private let sheetView = UIView()
    private let titleLabel = UILabel()
    private let signUpButton = UIButton()
    private let signInButton = UIButton()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }

    private func setupUI() {
        view.backgroundColor = .white
        
        backgroundImageView.translatesAutoresizingMaskIntoConstraints = false
        backgroundImageView.image = UIImage(named: "background4")
        backgroundImageView.contentMode = .scaleAspectFill
        backgroundImageView.clipsToBounds = true
        view.addSubview(backgroundImageView)

        sheetView.translatesAutoresizingMaskIntoConstraints = false
        sheetView.backgroundColor = .white
        sheetView.layer.cornerRadius = 12
        view.addSubview(sheetView)

        titleLabel.text = "Welcome to the biggest \nsneakers store app"
        titleLabel.font = .systemFont(ofSize: 28, weight: .bold)
        titleLabel.textAlignment = .center
        titleLabel.numberOfLines = 0
        
        signUpButton.setTitle("Sign Up", for: .normal)
        signUpButton.backgroundColor = .black
        signUpButton.titleLabel?.font = .systemFont(ofSize: 17, weight: .semibold)
        signUpButton.setTitleColor(.white, for: .normal)
        signUpButton.layer.cornerRadius = 28
        signUpButton.addTarget(self, action: #selector(openRegister), for: .touchUpInside)

        signInButton.setTitle("I already have an account", for: .normal)
        signInButton.setTitleColor(.black, for: .normal)
        signInButton.titleLabel?.font = .systemFont(ofSize: 17, weight: .semibold)
        signInButton.addTarget(self, action: #selector(openLogin), for: .touchUpInside)

        let stack = UIStackView(arrangedSubviews: [
            titleLabel,
            signUpButton,
            signInButton
        ])
        stack.axis = .vertical
        stack.spacing = 8
        stack.translatesAutoresizingMaskIntoConstraints = false

        sheetView.addSubview(stack)

        NSLayoutConstraint.activate([
            sheetView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            sheetView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            sheetView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            sheetView.heightAnchor.constraint(equalToConstant: 288),

            backgroundImageView.topAnchor.constraint(equalTo: view.topAnchor),
            backgroundImageView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            backgroundImageView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            backgroundImageView.bottomAnchor.constraint(equalTo: sheetView.topAnchor),

            stack.leadingAnchor.constraint(equalTo: sheetView.leadingAnchor, constant: 24),
            stack.trailingAnchor.constraint(equalTo: sheetView.trailingAnchor, constant: -24),
            stack.bottomAnchor.constraint(equalTo: sheetView.bottomAnchor, constant: -58),

            signUpButton.heightAnchor.constraint(equalToConstant: 54)
        ])
    }

    @objc private func openRegister() {
        let vc = RegisterViewController()
        navigationController?.pushViewController(vc, animated: true)
    }

    @objc private func openLogin() {
        let vc = LoginViewController()
        navigationController?.pushViewController(vc, animated: true)
    }
}
