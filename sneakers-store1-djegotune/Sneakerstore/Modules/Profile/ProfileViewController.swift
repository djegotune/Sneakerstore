import UIKit

class ProfileViewController: UIViewController {
    private let accountInfoButton = CustomProfileButton()
    private let orderHistoryButton = CustomProfileButton()
    private let shoeSizeButton = CustomProfileButton()
    private let howToKnowButton = CustomProfileButton()
    private let authenticityButton = CustomProfileButton()
    private let signOutButton = UIButton()
    
    private let userDefaults = UserDefaults.standard
    private let shoeSizeKey = "userShoeSize"
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupButtons()
        setupConstraints()
        loadSavedShoeSize()
    }
    
    private func setupUI() {
        view.backgroundColor = UIColor(hex: "#F6F6F6")
        
        view.addSubview(accountInfoButton)
        view.addSubview(orderHistoryButton)
        view.addSubview(shoeSizeButton)
        view.addSubview(howToKnowButton)
        view.addSubview(authenticityButton)
        view.addSubview(signOutButton)
    }
    
    private func setupButtons() {
        accountInfoButton.setTitle("Account Information", for: .normal)
        accountInfoButton.hasArrow = true
        accountInfoButton.hasExternalLink = false
        accountInfoButton.backgroundColor = .white
        
        orderHistoryButton.setTitle("Order History", for: .normal)
        orderHistoryButton.hasArrow = true
        orderHistoryButton.hasExternalLink = false
        orderHistoryButton.backgroundColor = .white
        orderHistoryButton.addTarget(self, action: #selector(orderHistoryTapped), for: .touchUpInside)
        
        shoeSizeButton.setTitle("Shoe size", for: .normal)
        shoeSizeButton.hasArrow = true
        shoeSizeButton.hasExternalLink = false
        shoeSizeButton.backgroundColor = .white
        shoeSizeButton.addTarget(self, action: #selector(shoeSizeTapped), for: .touchUpInside)
        
        howToKnowButton.setTitle("How to know your shoe size?", for: .normal)
        howToKnowButton.hasArrow = true
        howToKnowButton.hasExternalLink = true
        howToKnowButton.backgroundColor = .white
        
        authenticityButton.setTitle("How to check the authenticity of the shoe?", for: .normal)
        authenticityButton.hasArrow = true
        authenticityButton.hasExternalLink = true
        authenticityButton.backgroundColor = .white
        
        signOutButton.setTitle("Sign out", for: .normal)
        signOutButton.backgroundColor = .black
        signOutButton.setTitleColor(.white, for: .normal)
        signOutButton.layer.cornerRadius = 32
        signOutButton.translatesAutoresizingMaskIntoConstraints = false
        signOutButton.addTarget(self, action: #selector(signOutTapped), for: .touchUpInside)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            accountInfoButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            accountInfoButton.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            accountInfoButton.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            
            orderHistoryButton.topAnchor.constraint(equalTo: accountInfoButton.bottomAnchor, constant: 16),
            orderHistoryButton.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            orderHistoryButton.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            
            shoeSizeButton.topAnchor.constraint(equalTo: orderHistoryButton.bottomAnchor, constant: 16),
            shoeSizeButton.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            shoeSizeButton.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            
            howToKnowButton.topAnchor.constraint(equalTo: shoeSizeButton.bottomAnchor, constant: 16),
            howToKnowButton.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            howToKnowButton.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            
            authenticityButton.topAnchor.constraint(equalTo: howToKnowButton.bottomAnchor),
            authenticityButton.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            authenticityButton.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            
            signOutButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            signOutButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            signOutButton.heightAnchor.constraint(equalToConstant: 64),
            signOutButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -23)
        ])
    }
    
    private func loadSavedShoeSize() {
        if let savedSize = userDefaults.string(forKey: shoeSizeKey) {
            shoeSizeButton.valueText = savedSize
        } else {
            shoeSizeButton.valueText = "41,5"
        }
    }
    
    private func saveShoeSize(_ size: String) {
        userDefaults.set(size, forKey: shoeSizeKey)
        shoeSizeButton.valueText = size
    }
    
    @objc private func shoeSizeTapped() {
        let shoeSizeVC = ShoeSizeViewController()
        shoeSizeVC.currentSize = shoeSizeButton.valueText ?? "41,5"
        shoeSizeVC.onSave = { [weak self] newSize in
            self?.saveShoeSize(newSize)
        }
        
        navigationController?.pushViewController(shoeSizeVC, animated: true)
    }
    
    @objc private func orderHistoryTapped() {
        let orderHistoryVC = OrderHistoryViewController()
        navigationController?.pushViewController(orderHistoryVC, animated: true)
    }
    
    @objc private func signOutTapped() {
        let alert = UIAlertController(
            title: "Sign Out",
            message: "Are you sure you want to sign out?",
            preferredStyle: .alert
        )
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Sign Out", style: .destructive) { _ in
            print("User signed out")
        })
        
        present(alert, animated: true)
    }
}
