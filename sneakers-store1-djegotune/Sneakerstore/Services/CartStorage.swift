import UIKit

final class CartStorage {
    static let shared = CartStorage()
    private init() {}

    var items: [CartItemModel] = [] {
        didSet {
            NotificationCenter.default.post(name: .cartUpdated, object: nil)
        }
    }

    func add(item: CartItemModel) {
        if let index = items.firstIndex(where: { $0.id == item.id }) {
            items[index].quantity += 1
        } else {
            items.append(item)
        }
    }

    func totalCount() -> Int {
        items.reduce(0) { $0 + $1.quantity }
    }

    func clear() {
        items.removeAll()
    }
}
