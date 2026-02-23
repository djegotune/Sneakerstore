import UIKit

class CustomProfileButton: UIButton {
    private let arrowImageView = UIImageView()
    private let valueLabel = UILabel()
    
    var hasArrow: Bool = true {
        didSet {
            arrowImageView.isHidden = !hasArrow
        }
    }
    
    var hasExternalLink: Bool = false {
        didSet {
            if hasExternalLink {
                arrowImageView.image = UIImage(systemName: "arrow.up.right")
            } else {
                arrowImageView.image = UIImage(systemName: "chevron.right")
            }
        }
    }
    
    var valueText: String? {
        didSet {
            valueLabel.text = valueText
            valueLabel.isHidden = valueText == nil
        }
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupButton()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupButton()
    }
    
    private func setupButton() {
        backgroundColor = .white
        layer.cornerRadius = 0
        setTitleColor(.black, for: .normal)
        contentHorizontalAlignment = .left
        translatesAutoresizingMaskIntoConstraints = false
        
        arrowImageView.tintColor = .gray
        arrowImageView.translatesAutoresizingMaskIntoConstraints = false
        addSubview(arrowImageView)
        
        valueLabel.textColor = .gray
        valueLabel.translatesAutoresizingMaskIntoConstraints = false
        valueLabel.isHidden = true
        addSubview(valueLabel)
        
        NSLayoutConstraint.activate([
            heightAnchor.constraint(equalToConstant: 52),
            
            arrowImageView.centerYAnchor.constraint(equalTo: centerYAnchor),
            arrowImageView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            
            valueLabel.centerYAnchor.constraint(equalTo: centerYAnchor),
            valueLabel.trailingAnchor.constraint(equalTo: arrowImageView.leadingAnchor, constant: -8)
        ])
        
        titleEdgeInsets = UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 40)
    }
}
