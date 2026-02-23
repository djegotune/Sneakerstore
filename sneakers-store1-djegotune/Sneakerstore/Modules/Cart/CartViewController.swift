import UIKit

final class CartViewController: UIViewController {
    private let emptyCartVC = EmptyCartViewController()
    private let tableView = UITableView()
    private let confirmButton = UIButton()

    private var items: [CartItemModel] {
        CartStorage.shared.items
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        addEmptyCartView()
        updateEmptyState()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        tableView.reloadData()
        updateEmptyState()
    }

    private func addEmptyCartView() {
        addChild(emptyCartVC)
        emptyCartVC.view.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(emptyCartVC.view)

        NSLayoutConstraint.activate([
            emptyCartVC.view.topAnchor.constraint(equalTo: view.topAnchor),
            emptyCartVC.view.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            emptyCartVC.view.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            emptyCartVC.view.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])

        emptyCartVC.didMove(toParent: self)
    }

    private func updateEmptyState() {
        let isEmpty = items.isEmpty
        emptyCartVC.view.isHidden = !isEmpty
        tableView.isHidden = isEmpty
        confirmButton.isHidden = isEmpty
    }
    
    private func setupUI() {
        view.backgroundColor = .white
        title = "Cart"

        tableView.register(CartItemCell.self, forCellReuseIdentifier: CartItemCell.identifier)
        tableView.register(TotalFooterView.self, forHeaderFooterViewReuseIdentifier: "TotalFooterView")
        tableView.dataSource = self
        tableView.delegate = self
        tableView.separatorStyle = .none
        tableView.showsVerticalScrollIndicator = false
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.rowHeight = 160

        confirmButton.setTitle("Confirm Order", for: .normal)
        confirmButton.backgroundColor = .black
        confirmButton.setTitleColor(.white, for: .normal)
        confirmButton.layer.cornerRadius = 28
        confirmButton.titleLabel?.font = .systemFont(ofSize: 17, weight: .semibold)
        confirmButton.translatesAutoresizingMaskIntoConstraints = false
        confirmButton.addTarget(self, action: #selector(confirmTapped), for: .touchUpInside)

        view.addSubview(tableView)
        view.addSubview(confirmButton)
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: confirmButton.topAnchor, constant: -16),
            
            confirmButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            confirmButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            confirmButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -13),
            confirmButton.heightAnchor.constraint(equalToConstant: 54)
        ])
    }

    @objc private func confirmTapped() {
        let alert = UIAlertController(
            title: "Proceed with payment",
            message: "Are you sure you want to confirm?",
            preferredStyle: .alert
        )

        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Confirm", style: .default) { [weak self] _ in
            self?.showSuccessSheet()
        })

        present(alert, animated: true)
    }

    private func showSuccessSheet() {
        let sheet = OrderPlacedSheetViewController()
        sheet.modalPresentationStyle = .pageSheet

        if let controller = sheet.sheetPresentationController {
            controller.detents = [.custom { _ in 538 }]
            controller.prefersGrabberVisible = true
        }
        
        OrderHistoryStorage.shared.saveOrderFromCart()
        CartStorage.shared.clear()

        present(sheet, animated: true)
    }
}

extension CartViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        items.count
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        160
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(
            withIdentifier: CartItemCell.identifier,
            for: indexPath
        ) as! CartItemCell

        let item = items[indexPath.row]
        cell.configure(item: item)

        cell.onQuantityChanged = { [weak self] newQuantity in
            guard let self else { return }

            if newQuantity <= 0 {
                CartStorage.shared.items.remove(at: indexPath.row)
            } else {
                CartStorage.shared.items[indexPath.row].quantity = newQuantity
            }

            tableView.reloadData()
            self.updateEmptyState()
        }

        return cell
    }

    func tableView(_ tableView: UITableView, viewForFooterInSection section: Int) -> UIView? {
        guard let footerView = tableView.dequeueReusableHeaderFooterView(
            withIdentifier: "TotalFooterView"
        ) as? TotalFooterView else {
            return nil
        }
        
        let totalQuantity = items.reduce(0) { $0 + $1.quantity }
        let totalPrice = items.reduce(0) { $0 + $1.price * $1.quantity }
        
        footerView.configure(itemCount: totalQuantity, total: totalPrice)
        
        return footerView
    }

    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        50
    }
    
    func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        let deleteAction = UIContextualAction(
            style: .destructive,
            title: "Delete"
        ) { [weak self] (action, view, completionHandler) in
            guard let self = self else {
                completionHandler(false)
                return
            }
            
            CartStorage.shared.items.remove(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: .fade)
            self.updateEmptyState()
            completionHandler(true)
        }
        
        deleteAction.backgroundColor = .red
        deleteAction.title = "Delete"
        
        let configuration = UISwipeActionsConfiguration(actions: [deleteAction])
        configuration.performsFirstActionWithFullSwipe = true
        
        return configuration
    }
}
