import UIKit

final class OrderDetailViewController: UIViewController {
    var order: Order?
    
    private let scrollView: UIScrollView = {
        let scrollView = UIScrollView()
        scrollView.showsVerticalScrollIndicator = false
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        return scrollView
    }()
    
    private let contentView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let containerStackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupNavigationBar()
        setupOrderDetails()
    }
    
    private func setupUI() {
        view.backgroundColor = UIColor(hex: "#F6F6F6")
        
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        contentView.addSubview(containerStackView)
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
            
            containerStackView.topAnchor.constraint(equalTo: contentView.topAnchor),
            containerStackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            containerStackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            containerStackView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor)
        ])
    }
    
    private func setupNavigationBar() {
        navigationController?.navigationBar.tintColor = .black
        navigationItem.leftBarButtonItem = UIBarButtonItem(
            image: UIImage(systemName: "chevron.left"),
            style: .plain,
            target: self,
            action: #selector(backTapped)
        )
    }
    
    private func setupOrderDetails() {
        guard let order = order else { return }
        
        title = "Order #\(order.id)"
        
        let statusContainer = createContainerView(height: 50)
        let statusStack = createHorizontalStackView()
        statusContainer.addSubview(statusStack)
        
        let statusLabel = createLabel(text: "Ordered", fontSize: 13, weight: .regular, color: .black)
        let dateLabel = createLabel(text: order.formattedDate, fontSize: 13, weight: .bold, color: .black)
        
        statusStack.addArrangedSubview(statusLabel)
        statusStack.addArrangedSubview(dateLabel)
        
        NSLayoutConstraint.activate([
            statusStack.leadingAnchor.constraint(equalTo: statusContainer.leadingAnchor, constant: 16),
            statusStack.trailingAnchor.constraint(equalTo: statusContainer.trailingAnchor, constant: -16),
            statusStack.centerYAnchor.constraint(equalTo: statusContainer.centerYAnchor)
        ])
        
        let summaryContainer = createContainerView(height: 50)
        let summaryStack = createHorizontalStackView()
        summaryContainer.addSubview(summaryStack)
        
        let itemWord = order.totalItems == 1 ? "item" : "items"
        let itemsLabel = createLabel(text: "\(order.totalItems) \(itemWord): Total (Including Delivery)", fontSize: 13, weight: .regular, color: .black)
        let totalLabel = createLabel(text: "$\(order.totalPrice)", fontSize: 13, weight: .bold, color: .black)
        
        summaryStack.addArrangedSubview(itemsLabel)
        summaryStack.addArrangedSubview(totalLabel)
        
        NSLayoutConstraint.activate([
            summaryStack.leadingAnchor.constraint(equalTo: summaryContainer.leadingAnchor, constant: 16),
            summaryStack.trailingAnchor.constraint(equalTo: summaryContainer.trailingAnchor, constant: -16),
            summaryStack.centerYAnchor.constraint(equalTo: summaryContainer.centerYAnchor)
        ])
        
        containerStackView.addArrangedSubview(statusContainer)
        containerStackView.addArrangedSubview(summaryContainer)
        
        for item in order.items {
            let itemCard = createItemCard(for: item)
            containerStackView.addArrangedSubview(itemCard)
        }
    }
    
    private func createContainerView(height: CGFloat) -> UIView {
        let view = UIView()
        view.backgroundColor = .white
        view.translatesAutoresizingMaskIntoConstraints = false
        view.heightAnchor.constraint(equalToConstant: height).isActive = true
        return view
    }
    
    private func createHorizontalStackView() -> UIStackView {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.distribution = .equalSpacing
        stack.alignment = .center
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }
    
    private func createLabel(text: String, fontSize: CGFloat, weight: UIFont.Weight, color: UIColor) -> UILabel {
        let label = UILabel()
        label.text = text
        label.font = .systemFont(ofSize: fontSize, weight: weight)
        label.textColor = color
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }
    
    private func createItemCard(for item: OrderItem) -> UIView {
        let cardView = UIView()
        cardView.backgroundColor = .white
        cardView.translatesAutoresizingMaskIntoConstraints = false
        cardView.heightAnchor.constraint(equalToConstant: 160).isActive = true
        
        let imageView = UIImageView()
        let imageName = getImageName(for: item.brand)
        imageView.image = UIImage(named: imageName)
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        
        let titleLabel = UILabel()
        titleLabel.text = item.brand
        titleLabel.font = .systemFont(ofSize: 13, weight: .semibold)
        titleLabel.textColor = .black
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        
        let descriptionLabel = UILabel()
        descriptionLabel.text = item.name
        descriptionLabel.font = .systemFont(ofSize: 12, weight: .regular)
        descriptionLabel.textColor = .gray
        descriptionLabel.numberOfLines = 2
        descriptionLabel.translatesAutoresizingMaskIntoConstraints = false
        
        let priceLabel = UILabel()
        priceLabel.text = "\(item.quantity) • $\(item.price)"
        priceLabel.font = .systemFont(ofSize: 12, weight: .semibold)
        priceLabel.textColor = .black
        priceLabel.translatesAutoresizingMaskIntoConstraints = false
        
        cardView.addSubview(imageView)
        cardView.addSubview(titleLabel)
        cardView.addSubview(descriptionLabel)
        cardView.addSubview(priceLabel)
        
        NSLayoutConstraint.activate([
            imageView.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 16),
            imageView.centerYAnchor.constraint(equalTo: cardView.centerYAnchor),
            imageView.widthAnchor.constraint(equalToConstant: 140),
            imageView.heightAnchor.constraint(equalToConstant: 140),
            
            titleLabel.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 44),
            titleLabel.leadingAnchor.constraint(equalTo: imageView.trailingAnchor, constant: 16),
            titleLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -16),
            
            descriptionLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 2),
            descriptionLabel.leadingAnchor.constraint(equalTo: imageView.trailingAnchor, constant: 16),
            descriptionLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -16),
            
            priceLabel.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 2),
            priceLabel.leadingAnchor.constraint(equalTo: imageView.trailingAnchor, constant: 16),
            priceLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -16)
        ])
        
        return cardView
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
    
    @objc private func backTapped() {
        navigationController?.popViewController(animated: true)
    }
}
