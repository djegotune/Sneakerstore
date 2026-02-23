import UIKit

final class SneakerCell: UICollectionViewCell {
    static let identifier = "SneakerCell"
    
    private let imageView = UIImageView()
    private let brandLabel = UILabel()
    private let titleLabel = UILabel()
    private let priceLabel = UILabel()
    private let addButton = UIButton()
    
    private var model: SneakerModel?
    private var itemId: Int?
    
    var onAddTap: ((SneakerModel, Int) -> Void)?
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError()
    }
    
    private func setupUI() {
        backgroundColor = .white
        layer.cornerRadius = 4
        layer.borderWidth = 1
        layer.borderColor = UIColor.lightGray.withAlphaComponent(0.3).cgColor
        
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        
        brandLabel.font = .systemFont(ofSize: 13, weight: .bold)
        brandLabel.textColor = .gray
        brandLabel.translatesAutoresizingMaskIntoConstraints = false
        
        titleLabel.font = .systemFont(ofSize: 12)
        titleLabel.numberOfLines = 2
        titleLabel.textColor = .black
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        
        priceLabel.font = .systemFont(ofSize: 12, weight: .bold)
        priceLabel.textColor = .black
        priceLabel.translatesAutoresizingMaskIntoConstraints = false
        
        addButton.setTitle("Add to cart", for: .normal)
        addButton.backgroundColor = .black
        addButton.setTitleColor(.white, for: .normal)
        addButton.layer.cornerRadius = 18
        addButton.titleLabel?.font = .systemFont(ofSize: 14, weight: .medium)
        addButton.contentEdgeInsets = UIEdgeInsets(top: 0, left: 4, bottom: 0, right: 4)
        addButton.translatesAutoresizingMaskIntoConstraints = false
        addButton.addTarget(self, action: #selector(addTapped), for: .touchUpInside)
        
        contentView.addSubview(imageView)
        contentView.addSubview(brandLabel)
        contentView.addSubview(titleLabel)
        contentView.addSubview(priceLabel)
        contentView.addSubview(addButton)
        
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: contentView.topAnchor),
            imageView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            imageView.widthAnchor.constraint(equalToConstant: 166),
            imageView.heightAnchor.constraint(equalToConstant: 166),
            
            brandLabel.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 2),
            brandLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 4),
            brandLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -4),
            
            titleLabel.topAnchor.constraint(equalTo: brandLabel.bottomAnchor, constant: 2),
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 4),
            titleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -4),
            
            priceLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 4),
            priceLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 4),
            priceLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -4),
            
            addButton.topAnchor.constraint(equalTo: priceLabel.bottomAnchor, constant: 10),
            addButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            addButton.widthAnchor.constraint(equalToConstant: 166),
            addButton.heightAnchor.constraint(equalToConstant: 36),
            
            addButton.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12)
        ])
    }
    
    func configure(model: SneakerModel, id: Int, quantity: Int = 0, isInCart: Bool = false) {
        self.model = model
        self.itemId = id
        
        imageView.image = UIImage(named: model.image)
        brandLabel.text = model.brand
        titleLabel.text = model.title
        
        updateButtonState(quantity: quantity, isInCart: isInCart)
    }
    
    func updateButtonState(quantity: Int, isInCart: Bool) {
        if isInCart && quantity > 0 {
            addButton.setTitle("Remove", for: .normal)
            priceLabel.text = "\(quantity) - $\(model?.price ?? 0)"
        } else {
            addButton.setTitle("Add to cart", for: .normal)
            priceLabel.text = "$\(model?.price ?? 0)"
        }
    }
    
    @objc private func addTapped() {
        guard let model = model, let id = itemId else { return }
        
        UIView.animate(withDuration: 0.1, animations: {
            self.addButton.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
            self.addButton.backgroundColor = .darkGray
        }) { _ in
            UIView.animate(withDuration: 0.1) {
                self.addButton.transform = .identity
                self.addButton.backgroundColor = .black
            }
        }
        
        onAddTap?(model, id)
    }
}
