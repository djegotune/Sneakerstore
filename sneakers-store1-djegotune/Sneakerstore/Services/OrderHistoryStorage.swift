import Foundation

struct OrderItem: Codable {
    let brand: String
    let name: String
    let price: Int
    let quantity: Int
    
    var totalPrice: Int {
        return price * quantity
    }
}

struct Order: Codable {
    let id: Int
    let date: Date
    let status: String
    let totalItems: Int
    let totalPrice: Int
    let items: [OrderItem]
    
    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM.yyyy"
        return formatter.string(from: date)
    }
    
    var orderNumber: String {
        return "Order #\(id)"
    }
}

final class OrderHistoryStorage {
    static let shared = OrderHistoryStorage()
    private let userDefaultsKey = "orderHistory"
    
    private init() {}
    
    func saveOrder(_ order: Order) {
        var orders = loadOrders()
        orders.append(order)
        saveOrders(orders)
    }
    
    func loadOrders() -> [Order] {
        guard let data = UserDefaults.standard.data(forKey: userDefaultsKey),
              let orders = try? JSONDecoder().decode([Order].self, from: data) else {
            return []
        }
        return orders.sorted { $0.id > $1.id }
    }
    
    private func saveOrders(_ orders: [Order]) {
        if let data = try? JSONEncoder().encode(orders) {
            UserDefaults.standard.set(data, forKey: userDefaultsKey)
        }
    }
    
    func createOrderFromCart() -> Order? {
        let cartItems = CartStorage.shared.items
        
        guard !cartItems.isEmpty else { return nil }
        
        let orderItems = cartItems.map { item in
            OrderItem(
                brand: item.title,
                name: item.subtitle,
                price: item.price,
                quantity: item.quantity
            )
        }
        
        let totalItems = orderItems.reduce(0) { $0 + $1.quantity }
        let totalPrice = orderItems.reduce(0) { $0 + $1.totalPrice }
        
        let existingOrders = loadOrders()
        let newOrderId = (existingOrders.max(by: { $0.id < $1.id })?.id ?? 0) + 1
        
        return Order(
            id: newOrderId,
            date: Date(),
            status: "Ordered",
            totalItems: totalItems,
            totalPrice: totalPrice,
            items: orderItems
        )
    }
    
    func saveOrderFromCart() {
        guard let newOrder = createOrderFromCart() else { return }
        saveOrder(newOrder)
    }
}
