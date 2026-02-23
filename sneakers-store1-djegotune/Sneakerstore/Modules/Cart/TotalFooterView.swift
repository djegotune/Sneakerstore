import UIKit

final class TotalFooterView: UITableViewHeaderFooterView {
    private let itemsLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 13, weight: .regular)
        label.textColor = .black
        label.textAlignment = .left
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let totalPriceLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 13, weight: .bold)
        label.textColor = .black
        label.textAlignment = .right
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    override init(reuseIdentifier: String?) {
        super.init(reuseIdentifier: reuseIdentifier)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented - This view is designed to be created programmatically")
    }
    
    private func setupUI() {
        contentView.backgroundColor = .white
        
        contentView.addSubview(itemsLabel)
        contentView.addSubview(totalPriceLabel)
        
        NSLayoutConstraint.activate([
            itemsLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 16),
            itemsLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            itemsLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -16),
            
            totalPriceLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 16),
            totalPriceLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            totalPriceLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -16),
            
            itemsLabel.trailingAnchor.constraint(lessThanOrEqualTo: totalPriceLabel.leadingAnchor, constant: -8)
        ])
    }
    
    func configure(itemCount: Int, total: Int) {
        itemsLabel.text = "\(itemCount) items: Total (Including Delivery)"
        totalPriceLabel.text = "$\(total)"
    }
}
