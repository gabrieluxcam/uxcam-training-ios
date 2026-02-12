import UIKit

struct Product {
    let id: Int
    let name: String
    let price: Double
    let imageName: String
    let description: String
    let accentLight: UIColor
    let accentDark: UIColor
}

extension Product {
    static let sampleProducts: [Product] = [
        Product(id: 1, name: "Wireless Headphones", price: 79.99, imageName: "headphones",
                description: "Premium wireless headphones with active noise cancellation. Enjoy crystal-clear audio and all-day comfort with memory foam ear cushions.",
                accentLight: UIColor(red: 243/255, green: 232/255, blue: 255/255, alpha: 1),
                accentDark: UIColor(red: 124/255, green: 58/255, blue: 237/255, alpha: 1)),
        Product(id: 2, name: "Smart Watch", price: 199.99, imageName: "applewatch.watchface",
                description: "Stay connected with this sleek smart watch. Track your fitness, receive notifications, and monitor your health metrics on the go.",
                accentLight: UIColor(red: 220/255, green: 252/255, blue: 231/255, alpha: 1),
                accentDark: UIColor(red: 5/255, green: 150/255, blue: 105/255, alpha: 1)),
        Product(id: 3, name: "Laptop Stand", price: 49.99, imageName: "laptopcomputer",
                description: "Ergonomic aluminum laptop stand that elevates your screen to eye level. Improves posture and keeps your laptop cool.",
                accentLight: UIColor(red: 255/255, green: 237/255, blue: 213/255, alpha: 1),
                accentDark: UIColor(red: 234/255, green: 88/255, blue: 12/255, alpha: 1)),
        Product(id: 4, name: "USB-C Hub", price: 39.99, imageName: "cable.connector.horizontal",
                description: "Expand your connectivity with this 7-in-1 USB-C hub. Includes HDMI, USB-A, SD card reader, and ethernet ports.",
                accentLight: UIColor(red: 204/255, green: 251/255, blue: 241/255, alpha: 1),
                accentDark: UIColor(red: 13/255, green: 148/255, blue: 136/255, alpha: 1)),
        Product(id: 5, name: "Mechanical Keyboard", price: 129.99, imageName: "keyboard.fill",
                description: "Tactile mechanical keyboard with customizable RGB backlighting. Features hot-swappable switches and a premium build quality.",
                accentLight: UIColor(red: 255/255, green: 228/255, blue: 230/255, alpha: 1),
                accentDark: UIColor(red: 225/255, green: 29/255, blue: 72/255, alpha: 1)),
        Product(id: 6, name: "Desk Lamp", price: 34.99, imageName: "lamp.desk.fill",
                description: "Modern LED desk lamp with adjustable brightness and color temperature. Touch controls and a flexible gooseneck design.",
                accentLight: UIColor(red: 254/255, green: 249/255, blue: 195/255, alpha: 1),
                accentDark: UIColor(red: 217/255, green: 119/255, blue: 6/255, alpha: 1)),
        Product(id: 7, name: "Monitor Arm", price: 89.99, imageName: "display",
                description: "Heavy-duty monitor arm with full range of motion. Supports monitors up to 32 inches and frees up valuable desk space.",
                accentLight: UIColor(red: 224/255, green: 242/255, blue: 254/255, alpha: 1),
                accentDark: UIColor(red: 2/255, green: 132/255, blue: 199/255, alpha: 1)),
        Product(id: 8, name: "Webcam HD", price: 59.99, imageName: "web.camera.fill",
                description: "Full HD 1080p webcam with built-in microphone and auto-focus. Perfect for video calls, streaming, and content creation.",
                accentLight: UIColor(red: 238/255, green: 242/255, blue: 255/255, alpha: 1),
                accentDark: UIColor(red: 79/255, green: 70/255, blue: 229/255, alpha: 1))
    ]
}
