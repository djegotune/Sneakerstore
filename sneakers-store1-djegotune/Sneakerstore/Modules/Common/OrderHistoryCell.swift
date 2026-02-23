import UIKit

final class OrderHistoryCell: UITableViewCell {
    private let containerView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let imagesContainer: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor(hex: "#C7C7CC")
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let orderNumberLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 17, weight: .bold)
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let dateLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 12, weight: .regular)
        label.textColor = .gray
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let summaryLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 12, weight: .bold)
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let arrowImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(systemName: "chevron.right")
        imageView.tintColor = .gray
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private var imageViews: [UIImageView] = []
    private let maxVisibleImages = 3
    private let imageOverlap: CGFloat = -15
    private let imageSize: CGFloat = 44
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        selectionStyle = .none
        backgroundColor = UIColor(hex: "#F6F6F6")
        contentView.backgroundColor = UIColor(hex: "#F6F6F6")
        
        contentView.addSubview(containerView)
        containerView.addSubview(imagesContainer)
        containerView.addSubview(orderNumberLabel)
        containerView.addSubview(dateLabel)
        containerView.addSubview(summaryLabel)
        containerView.addSubview(arrowImageView)
        
        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: contentView.topAnchor),
            containerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            containerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            containerView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -16),
            
            imagesContainer.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            imagesContainer.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
            imagesContainer.widthAnchor.constraint(equalToConstant: 120),
            imagesContainer.heightAnchor.constraint(equalToConstant: 100),
            
            orderNumberLabel.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 16),
            orderNumberLabel.leadingAnchor.constraint(equalTo: imagesContainer.trailingAnchor, constant: 10),
            
            dateLabel.topAnchor.constraint(equalTo: orderNumberLabel.bottomAnchor, constant: 2),
            dateLabel.leadingAnchor.constraint(equalTo: imagesContainer.trailingAnchor, constant: 10),
            
            summaryLabel.topAnchor.constraint(equalTo: dateLabel.bottomAnchor, constant: 12),
            summaryLabel.leadingAnchor.constraint(equalTo: imagesContainer.trailingAnchor, constant: 10),
            summaryLabel.bottomAnchor.constraint(lessThanOrEqualTo: containerView.bottomAnchor, constant: -16),
            
            arrowImageView.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
            arrowImageView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -16),
            arrowImageView.widthAnchor.constraint(equalToConstant: 20),
            arrowImageView.heightAnchor.constraint(equalToConstant: 20)
        ])
    }
    
    func configure(with order: Order) {
        orderNumberLabel.text = order.orderNumber
        dateLabel.text = order.formattedDate
        
        let itemWord = order.totalItems == 1 ? "item" : "items"
        summaryLabel.text = "\(order.totalItems) \(itemWord) - $\(order.totalPrice)"
        
        setupOrderImages(order: order)
    }
    
    private func setupOrderImages(order: Order) {
        imageViews.forEach { $0.removeFromSuperview() }
        imageViews.removeAll()
        
        let itemsToShow = Array(order.items.prefix(maxVisibleImages))
        
        for (index, item) in itemsToShow.enumerated() {
            let imageView = createSneakerImageView(for: item, index: index)
            imagesContainer.addSubview(imageView)
            imageViews.append(imageView)
        }
        
        setupImageConstraints()
    }
    
    private func createSneakerImageView(for item: OrderItem, index: Int) -> UIImageView {
        let imageView = UIImageView()
        
        let imageName = getImageName(for: item.brand)
        imageView.image = UIImage(named: imageName)
        
        imageView.contentMode = .scaleAspectFit
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = imageSize / 2
        imageView.layer.borderWidth = 2
        imageView.layer.borderColor = UIColor(hex: "#C7C7CC").cgColor
        imageView.backgroundColor = .white
        imageView.translatesAutoresizingMaskIntoConstraints = false
        
        return imageView
    }
    
    private func setupImageConstraints() {
        guard !imageViews.isEmpty else { return }
        
        let totalImagesWidth = CGFloat(imageViews.count) * imageSize + CGFloat(imageViews.count - 1) * imageOverlap
        let startX = (120 - totalImagesWidth + imageSize) / 2
        
        for (index, imageView) in imageViews.enumerated() {
            NSLayoutConstraint.activate([
                imageView.widthAnchor.constraint(equalToConstant: imageSize),
                imageView.heightAnchor.constraint(equalToConstant: imageSize),
                imageView.centerYAnchor.constraint(equalTo: imagesContainer.centerYAnchor),
                imageView.centerXAnchor.constraint(
                    equalTo: imagesContainer.leadingAnchor,
                    constant: startX + CGFloat(index) * (imageSize + imageOverlap)
                )
            ])
        }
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
}
