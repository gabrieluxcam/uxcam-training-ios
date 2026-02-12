import Foundation

extension Notification.Name {
    static let cartDidUpdate = Notification.Name("cartDidUpdate")
}

class CartManager {
    static let shared = CartManager()
    private init() {}

    struct CartItem {
        let product: Product
        var quantity: Int
    }

    private(set) var items: [CartItem] = []

    func addItem(_ product: Product, quantity: Int = 1) {
        if let index = items.firstIndex(where: { $0.product.id == product.id }) {
            items[index].quantity += quantity
        } else {
            items.append(CartItem(product: product, quantity: quantity))
        }
        notifyUpdate()
    }

    func removeItem(at index: Int) {
        guard index >= 0 && index < items.count else { return }
        items.remove(at: index)
        notifyUpdate()
    }

    func clearCart() {
        items.removeAll()
        notifyUpdate()
    }

    var subtotal: Double {
        items.reduce(0) { $0 + ($1.product.price * Double($1.quantity)) }
    }

    var itemCount: Int {
        items.reduce(0) { $0 + $1.quantity }
    }

    private func notifyUpdate() {
        NotificationCenter.default.post(name: .cartDidUpdate, object: nil)
    }
}
