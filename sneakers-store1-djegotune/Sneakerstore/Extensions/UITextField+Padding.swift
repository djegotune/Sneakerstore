import UIKit

extension UITextField {
    func setLeftPadding(_ value: CGFloat) {
        let view = UIView(frame: CGRect(x: 0, y: 0, width: value, height: 0))
        leftView = view
        leftViewMode = .always
    }
}
