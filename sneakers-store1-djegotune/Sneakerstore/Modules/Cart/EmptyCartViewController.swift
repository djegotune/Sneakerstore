import UIKit

final class EmptyCartViewController: UIViewController {
    private let titleLabel = UILabel()
    private let subtitleLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.navigationBar.isTranslucent = true
        navigationController?.navigationBar.setBackgroundImage(UIImage(), for: .default)
        navigationController?.navigationBar.shadowImage = UIImage()
    }

    private func setupUI() {
        view.backgroundColor = UIColor(hex: "#F6F6F6")

        if #available(iOS 11.0, *) {
            view.insetsLayoutMarginsFromSafeArea = false
        }
        
        setupBackgroundImage()
        
        titleLabel.text = "Cart is empty"
        titleLabel.font = .systemFont(ofSize: 28, weight: .bold)
        titleLabel.textAlignment = .center
        titleLabel.textColor = .black

        subtitleLabel.text = "Find interesting models in the Catalog"
        subtitleLabel.font = .systemFont(ofSize: 17, weight: .regular)
        subtitleLabel.textAlignment = .center
        subtitleLabel.textColor = .black

        let stack = UIStackView(arrangedSubviews: [titleLabel, subtitleLabel])
        stack.axis = .vertical
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: 50)
        ])
    }
    
    private func setupBackgroundImage() {
        guard let image = UIImage(named: "Vector") else { return }
        
        let imageView = UIImageView(image: image)
        
        let topSafeArea: CGFloat
        if #available(iOS 11.0, *) {
            topSafeArea = view.safeAreaInsets.top
        } else {
            topSafeArea = UIApplication.shared.statusBarFrame.height
        }
        
        let imageAspectRatio = image.size.height / image.size.width
        let imageHeight = view.bounds.width * imageAspectRatio
        
        imageView.frame = CGRect(
            x: 0,
            y: -topSafeArea,
            width: view.bounds.width,
            height: imageHeight
        )
        
        imageView.autoresizingMask = [.flexibleWidth]
        imageView.contentMode = .scaleAspectFit
        
        view.insertSubview(imageView, at: 0)
    }
}
