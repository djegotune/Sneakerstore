import UIKit

class ShoeSizeViewController: UIViewController {
    var currentSize: String = "41,5"
    var onSave: ((String) -> Void)?
    
    private var bottomConstraint: NSLayoutConstraint!
    
    private let shoeSizeTextField: UITextField = {
        let textField = UITextField()
        textField.font = .systemFont(ofSize: 17, weight: .regular)
        textField.textAlignment = .left
        textField.textColor = .gray
        textField.borderStyle = .none
        textField.translatesAutoresizingMaskIntoConstraints = false
        
        let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: 16, height: 48))
        textField.leftView = paddingView
        textField.leftViewMode = .always
        
        return textField
    }()
    
    private let textFieldContainerView: UIView = {
        let view = UIView()
        view.layer.borderWidth = 2
        view.layer.borderColor = UIColor.black.cgColor
        view.layer.cornerRadius = 12
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let saveButton: UIButton = {
        let button = UIButton()
        button.setTitle("Save changes", for: .normal)
        button.backgroundColor = .black
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 28
        button.titleLabel?.font = .systemFont(ofSize: 17, weight: .semibold)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupNavigationBar()
        setupKeyboard()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        self.shoeSizeTextField.becomeFirstResponder()
    }
    
    private func setupUI() {
        view.backgroundColor = .white
        
        shoeSizeTextField.text = currentSize
        shoeSizeTextField.placeholder = "Enter shoe size"
        
        textFieldContainerView.addSubview(shoeSizeTextField)
        view.addSubview(textFieldContainerView)
        view.addSubview(saveButton)
        
        bottomConstraint = saveButton.bottomAnchor.constraint(
            equalTo: view.safeAreaLayoutGuide.bottomAnchor,
            constant: -16
        )
        
        NSLayoutConstraint.activate([
            textFieldContainerView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 32),
            textFieldContainerView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            textFieldContainerView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            textFieldContainerView.heightAnchor.constraint(equalToConstant: 48),
            
            shoeSizeTextField.topAnchor.constraint(equalTo: textFieldContainerView.topAnchor),
            shoeSizeTextField.leadingAnchor.constraint(equalTo: textFieldContainerView.leadingAnchor),
            shoeSizeTextField.trailingAnchor.constraint(equalTo: textFieldContainerView.trailingAnchor),
            shoeSizeTextField.bottomAnchor.constraint(equalTo: textFieldContainerView.bottomAnchor),
            
            saveButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            saveButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            saveButton.heightAnchor.constraint(equalToConstant: 54),
            bottomConstraint
        ])
        
        saveButton.addTarget(self, action: #selector(saveTapped), for: .touchUpInside)
    }
    
    private func setupNavigationBar() {
        title = "Shoe Size"
    }
    
    private func setupKeyboard() {
        shoeSizeTextField.keyboardType = .decimalPad
        
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(keyboardWillShow(_:)),
            name: UIResponder.keyboardWillShowNotification,
            object: nil
        )
        
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(keyboardWillHide(_:)),
            name: UIResponder.keyboardWillHideNotification,
            object: nil
        )
        
        shoeSizeTextField.addTarget(self, action: #selector(textFieldDidChange), for: .editingChanged)
    }
    
    @objc private func saveTapped() {
        guard let newSize = shoeSizeTextField.text, !newSize.isEmpty else {
            showAlert(title: "Error", message: "Please enter your shoe size")
            return
        }
        
        onSave?(newSize)
        navigationController?.popViewController(animated: true)
    }
    
    @objc private func textFieldDidChange() {
        shoeSizeTextField.textColor = .black
    }
    
    @objc private func keyboardWillShow(_ notification: Notification) {
        guard let keyboardFrame = notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect,
              let window = view.window else {
            return
        }
        
        let keyboardFrameInView = view.convert(keyboardFrame, from: window)
        let safeAreaBottom = view.safeAreaLayoutGuide.layoutFrame.maxY
        let keyboardTop = keyboardFrameInView.minY
        
        let offset = keyboardTop - safeAreaBottom - 16
        
        if offset < 0 {
            bottomConstraint.constant = offset - 16
        } else {
            bottomConstraint.constant = -16
        }
        
        UIView.animate(withDuration: 0.3) {
            self.view.layoutIfNeeded()
        }
    }
    
    @objc private func keyboardWillHide(_ notification: Notification) {
        bottomConstraint.constant = -16
        
        UIView.animate(withDuration: 0.3) {
            self.view.layoutIfNeeded()
        }
    }
    
    private func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
}
