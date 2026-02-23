import UIKit

final class CartItemCell: UITableViewCell {
    static let identifier = "CartItemCell"

    private let sneakerImageView = UIImageView()
    private let titleLabel = UILabel()
    private let subtitleLabel = UILabel()
    private let priceLabel = UILabel()
    private let minusButton = UIButton()
    private let plusButton = UIButton()
    private let quantityLabel = UILabel()
    private let stepperView = UIView()

    var onQuantityChanged: ((Int) -> Void)?
    private var quantity = 1

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }

    required init?(coder: NSCoder) {
        fatalError()
    }

    private func setupUI() {
        selectionStyle = .none
        contentView.backgroundColor = .white
        
        let heightConstraint = contentView.heightAnchor.constraint(equalToConstant: 160)
        heightConstraint.priority = UILayoutPriority.required
        heightConstraint.isActive = true

        sneakerImageView.contentMode = .scaleAspectFit
        sneakerImageView.backgroundColor = .white
        sneakerImageView.translatesAutoresizingMaskIntoConstraints = false

        titleLabel.font = .systemFont(ofSize: 16, weight: .bold)
        titleLabel.textColor = .black
        titleLabel.backgroundColor = .white
        titleLabel.numberOfLines = 1
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        subtitleLabel.font = .systemFont(ofSize: 13)
        subtitleLabel.textColor = .gray
        subtitleLabel.backgroundColor = .white
        subtitleLabel.numberOfLines = 2
        subtitleLabel.translatesAutoresizingMaskIntoConstraints = false

        priceLabel.font = .systemFont(ofSize: 16, weight: .bold)
        priceLabel.textColor = .black
        priceLabel.backgroundColor = .white
        priceLabel.translatesAutoresizingMaskIntoConstraints = false

        stepperView.backgroundColor = .black
        stepperView.layer.cornerRadius = 18
        stepperView.translatesAutoresizingMaskIntoConstraints = false

        minusButton.setTitle("−", for: .normal)
        plusButton.setTitle("+", for: .normal)
        minusButton.setTitleColor(.white, for: .normal)
        plusButton.setTitleColor(.white, for: .normal)
        minusButton.titleLabel?.font = .systemFont(ofSize: 20, weight: .medium)
        plusButton.titleLabel?.font = .systemFont(ofSize: 20, weight: .medium)
        minusButton.translatesAutoresizingMaskIntoConstraints = false
        plusButton.translatesAutoresizingMaskIntoConstraints = false

        quantityLabel.textColor = .white
        quantityLabel.textAlignment = .center
        quantityLabel.font = .systemFont(ofSize: 16, weight: .medium)
        quantityLabel.translatesAutoresizingMaskIntoConstraints = false

        minusButton.addTarget(self, action: #selector(minusTapped), for: .touchUpInside)
        plusButton.addTarget(self, action: #selector(plusTapped), for: .touchUpInside)

        contentView.addSubview(sneakerImageView)
        contentView.addSubview(titleLabel)
        contentView.addSubview(subtitleLabel)
        contentView.addSubview(priceLabel)
        contentView.addSubview(stepperView)

        stepperView.addSubview(minusButton)
        stepperView.addSubview(quantityLabel)
        stepperView.addSubview(plusButton)

        let screenWidth = UIScreen.main.bounds.width
        let baseWidth: CGFloat = 375
        let scaleFactor = min(1.2, max(0.9, screenWidth / baseWidth))
        
        let baseLeftInset: CGFloat = 16
        let baseTitleTopInset: CGFloat = 21
        let baseTitleRightInset: CGFloat = 18
        let baseSubtitleTitleSpacing: CGFloat = 2
        let basePriceSubtitleSpacing: CGFloat = 4
        let basePriceStepperSpacing: CGFloat = 10
        let baseStepperBottomInset: CGFloat = 21
        let baseStepperRightInset: CGFloat = 52
        
        let leftInset = baseLeftInset * scaleFactor
        let titleTopInset = baseTitleTopInset * scaleFactor
        let titleRightInset = baseTitleRightInset * scaleFactor
        let subtitleTitleSpacing = baseSubtitleTitleSpacing * scaleFactor
        let priceSubtitleSpacing = basePriceSubtitleSpacing * scaleFactor
        let priceStepperSpacing = basePriceStepperSpacing * scaleFactor
        let stepperBottomInset = baseStepperBottomInset * scaleFactor
        let stepperRightInset = baseStepperRightInset * scaleFactor
        
        let imageSize: CGFloat = 140
        let stepperWidth: CGFloat = 166
        let stepperHeight: CGFloat = 36

        NSLayoutConstraint.activate([
            sneakerImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: leftInset),
            sneakerImageView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            sneakerImageView.widthAnchor.constraint(equalToConstant: imageSize),
            sneakerImageView.heightAnchor.constraint(equalToConstant: imageSize),
            
            titleLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: titleTopInset),
            titleLabel.leadingAnchor.constraint(equalTo: sneakerImageView.trailingAnchor, constant: leftInset),
            titleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -titleRightInset),
            
            subtitleLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: subtitleTitleSpacing),
            subtitleLabel.leadingAnchor.constraint(equalTo: sneakerImageView.trailingAnchor, constant: leftInset),
            subtitleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -titleRightInset),
            
            priceLabel.topAnchor.constraint(equalTo: subtitleLabel.bottomAnchor, constant: priceSubtitleSpacing),
            priceLabel.leadingAnchor.constraint(equalTo: sneakerImageView.trailingAnchor, constant: leftInset),
            priceLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -titleRightInset),
            
            stepperView.topAnchor.constraint(equalTo: priceLabel.bottomAnchor, constant: priceStepperSpacing),
            stepperView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -stepperRightInset),
            stepperView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -stepperBottomInset),
            stepperView.widthAnchor.constraint(equalToConstant: stepperWidth),
            stepperView.heightAnchor.constraint(equalToConstant: stepperHeight),
            
            minusButton.leadingAnchor.constraint(equalTo: stepperView.leadingAnchor, constant: 12),
            minusButton.centerYAnchor.constraint(equalTo: stepperView.centerYAnchor),
            minusButton.widthAnchor.constraint(equalToConstant: 24),
            minusButton.heightAnchor.constraint(equalToConstant: 24),
            
            quantityLabel.centerXAnchor.constraint(equalTo: stepperView.centerXAnchor),
            quantityLabel.centerYAnchor.constraint(equalTo: stepperView.centerYAnchor),
            quantityLabel.widthAnchor.constraint(equalToConstant: 40),
            
            plusButton.trailingAnchor.constraint(equalTo: stepperView.trailingAnchor, constant: -12),
            plusButton.centerYAnchor.constraint(equalTo: stepperView.centerYAnchor),
            plusButton.widthAnchor.constraint(equalToConstant: 24),
            plusButton.heightAnchor.constraint(equalToConstant: 24)
        ])
    }

    func configure(item: CartItemModel) {
        sneakerImageView.image = UIImage(named: item.imageName)
        titleLabel.text = item.title
        subtitleLabel.text = item.subtitle
        priceLabel.text = "$\(item.price)"
        quantity = item.quantity
        quantityLabel.text = "\(quantity)"
    }

    @objc private func minusTapped() {
        quantity -= 1
        onQuantityChanged?(quantity)
    }

    @objc private func plusTapped() {
        quantity += 1
        onQuantityChanged?(quantity)
    }
}
