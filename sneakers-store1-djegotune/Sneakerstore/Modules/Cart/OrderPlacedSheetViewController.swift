import UIKit

final class OrderPlacedSheetViewController: UIViewController {
    private let backgroundImageView = UIImageView()
    private let imageContainerView = UIView()
    private let firstCircleView = UIView()
    private let secondCircleView = UIView()
    private let firstImageView = UIImageView()
    private let secondImageView = UIImageView()
    private let successLabel = UILabel()
    private let backButton = UIButton()
    
    private var lastOrderItems: [OrderItem] = []
    private let circleSize: CGFloat = 170
    private let borderWidth: CGFloat = 10
    private let overlapOffset: CGFloat = 50
    private let verticalOffset: CGFloat = 50
    private let labelButtonSpacing: CGFloat = 24

    override func viewDidLoad() {
        super.viewDidLoad()
        loadLastOrderItems()
        setupUI()
    }
    
    private func loadLastOrderItems() {
        let allOrders = OrderHistoryStorage.shared.loadOrders()
        
        if let lastOrder = allOrders.first {
            lastOrderItems = lastOrder.items
        } else {
            lastOrderItems = CartStorage.shared.items.map { cartItem in
                OrderItem(brand: cartItem.title, name: cartItem.subtitle, price: cartItem.price, quantity: cartItem.quantity)
            }
        }
    }
    
    private func setupUI() {
        view.backgroundColor = .white
        setupBackgroundImage()
        setupImageContainer()
        setupFirstCircle()
        setupSecondCircle()
        setupSuccessLabel()
        setupBackButton()
        setupConstraints()
    }
    
    private func setupBackgroundImage() {
        backgroundImageView.image = UIImage(named: "Vector")
        backgroundImageView.contentMode = .scaleAspectFill
        backgroundImageView.clipsToBounds = true
        backgroundImageView.translatesAutoresizingMaskIntoConstraints = false
        
        view.insertSubview(backgroundImageView, at: 0)
        
        NSLayoutConstraint.activate([
            backgroundImageView.topAnchor.constraint(equalTo: view.topAnchor),
            backgroundImageView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            backgroundImageView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            backgroundImageView.heightAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.75)
        ])
    }
    
    private func setupImageContainer() {
        imageContainerView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(imageContainerView)
    }
    
    private func setupFirstCircle() {
        firstCircleView.backgroundColor = .white
        firstCircleView.layer.cornerRadius = circleSize / 2
        firstCircleView.layer.borderWidth = borderWidth
        firstCircleView.layer.borderColor = UIColor.systemGray5.cgColor
        firstCircleView.clipsToBounds = true
        firstCircleView.translatesAutoresizingMaskIntoConstraints = false
        
        if let firstItem = lastOrderItems.first {
            let firstImageName = getImageName(for: firstItem.brand)
            firstImageView.image = UIImage(named: firstImageName)
        }
        firstImageView.contentMode = .scaleAspectFit
        firstImageView.clipsToBounds = true
        firstImageView.translatesAutoresizingMaskIntoConstraints = false
        
        firstCircleView.addSubview(firstImageView)
        imageContainerView.addSubview(firstCircleView)
        
        NSLayoutConstraint.activate([
            firstCircleView.widthAnchor.constraint(equalToConstant: circleSize),
            firstCircleView.heightAnchor.constraint(equalToConstant: circleSize),
            firstCircleView.leadingAnchor.constraint(equalTo: imageContainerView.leadingAnchor),
            firstCircleView.topAnchor.constraint(equalTo: imageContainerView.topAnchor),
            
            firstImageView.centerXAnchor.constraint(equalTo: firstCircleView.centerXAnchor),
            firstImageView.centerYAnchor.constraint(equalTo: firstCircleView.centerYAnchor),
            firstImageView.widthAnchor.constraint(equalToConstant: circleSize - 40),
            firstImageView.heightAnchor.constraint(equalToConstant: circleSize - 40)
        ])
    }
    
    private func setupSecondCircle() {
        secondCircleView.backgroundColor = .white
        secondCircleView.layer.cornerRadius = circleSize / 2
        secondCircleView.layer.borderWidth = borderWidth
        secondCircleView.layer.borderColor = UIColor.systemGray5.cgColor
        secondCircleView.clipsToBounds = true
        secondCircleView.translatesAutoresizingMaskIntoConstraints = false
        
        if lastOrderItems.count > 1 {
            let secondItem = lastOrderItems[1]
            let secondImageName = getImageName(for: secondItem.brand)
            secondImageView.image = UIImage(named: secondImageName)
        } else if let firstItem = lastOrderItems.first {
            let firstImageName = getImageName(for: firstItem.brand)
            secondImageView.image = UIImage(named: firstImageName)
        }
        
        secondImageView.contentMode = .scaleAspectFit
        secondImageView.clipsToBounds = true
        secondImageView.translatesAutoresizingMaskIntoConstraints = false
        
        secondCircleView.addSubview(secondImageView)
        imageContainerView.addSubview(secondCircleView)
        
        NSLayoutConstraint.activate([
            secondCircleView.widthAnchor.constraint(equalToConstant: circleSize),
            secondCircleView.heightAnchor.constraint(equalToConstant: circleSize),
            secondCircleView.trailingAnchor.constraint(equalTo: imageContainerView.trailingAnchor),
            secondCircleView.topAnchor.constraint(equalTo: imageContainerView.topAnchor, constant: verticalOffset),
            secondCircleView.leadingAnchor.constraint(equalTo: firstCircleView.trailingAnchor, constant: -overlapOffset),
            
            secondImageView.centerXAnchor.constraint(equalTo: secondCircleView.centerXAnchor),
            secondImageView.centerYAnchor.constraint(equalTo: secondCircleView.centerYAnchor),
            secondImageView.widthAnchor.constraint(equalToConstant: circleSize - 40),
            secondImageView.heightAnchor.constraint(equalToConstant: circleSize - 40)
        ])
    }
    
    private func getImageName(for brand: String) -> String {
        switch brand.lowercased() {
        case "nike": return "sneakers5"
        case "adidas": return "sneakers6"
        case "jordan": return "sneakers3"
        case "off-white": return "sneakers2"
        case "dolce & gabbana": return "sneakers1"
        default: return "sneakers4"
        }
    }
    
    private func setupSuccessLabel() {
        successLabel.text = "Your order is successfully placed. Thanks!"
        successLabel.font = .systemFont(ofSize: 28, weight: .bold)
        successLabel.textAlignment = .center
        successLabel.numberOfLines = 0
        successLabel.textColor = .black
        successLabel.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(successLabel)
    }
    
    private func setupBackButton() {
        backButton.setTitle("Get back to shopping", for: .normal)
        backButton.backgroundColor = .black
        backButton.setTitleColor(.white, for: .normal)
        backButton.layer.cornerRadius = 28
        backButton.translatesAutoresizingMaskIntoConstraints = false
        backButton.addTarget(self, action: #selector(backTapped), for: .touchUpInside)
        
        view.addSubview(backButton)
    }
    
    private func setupConstraints() {
        let containerWidth = (circleSize * 2) - overlapOffset
        
        NSLayoutConstraint.activate([
            imageContainerView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 100),
            imageContainerView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            imageContainerView.widthAnchor.constraint(equalToConstant: containerWidth),
            imageContainerView.heightAnchor.constraint(equalToConstant: circleSize + verticalOffset),
            
            backButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            backButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),
            backButton.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -58),
            backButton.heightAnchor.constraint(equalToConstant: 54),
            
            successLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            successLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),
            successLabel.bottomAnchor.constraint(equalTo: backButton.topAnchor, constant: -labelButtonSpacing)
        ])
    }
    
    @objc private func backTapped() {
        CartStorage.shared.clear()
        
        if let tabBarController = presentingViewController as? UITabBarController {
            tabBarController.selectedIndex = 0
        }
        
        dismiss(animated: true)
    }
}
