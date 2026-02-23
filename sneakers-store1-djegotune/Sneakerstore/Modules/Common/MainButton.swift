import UIKit

final class MainButton: UIButton {
    func setup(title: String) {
        setTitle(title, for: .normal)
        backgroundColor = .black
        setTitleColor(.white, for: .normal)
        titleLabel?.font = .systemFont(ofSize: 17, weight: .medium)
        layer.cornerRadius = 32
    }
}
