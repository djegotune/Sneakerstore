import UIKit

final class CatalogViewController: UIViewController {
    private var collectionView: UICollectionView!
    
    private struct CartItemCount {
        var quantity: Int = 0
        var isInCart: Bool = false
    }
    
    private var itemCounts: [Int: CartItemCount] = [:]
    
    private let items: [SneakerModel] = [
        SneakerModel(image: "sneakers1", brand: "Dolce & Gabbana", title: "Кеды с принтом граффити", price: 1251),
        SneakerModel(image: "sneakers2", brand: "Off-White", title: "Кроссовки Off-Court 3.0", price: 551),
        SneakerModel(image: "sneakers3", brand: "Jordan", title: "Кеды с принтом граффити", price: 1251),
        SneakerModel(image: "sneakers4", brand: "Jordan", title: "Кеды с принтом граффити", price: 1251),
        SneakerModel(image: "sneakers5", brand: "Nike", title: "Air Force Limited", price: 899),
        SneakerModel(image: "sneakers6", brand: "Adidas", title: "Yeezy Boost", price: 999)
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        
        navigationController?.tabBarItem.title = "Catalog"
        tabBarItem?.title = "Catalog"
        
        for (index, _) in items.enumerated() {
            itemCounts[index] = CartItemCount()
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        updateItemCountsFromCart()
        navigationController?.tabBarItem.title = "Catalog"
    }
    
    override func viewWillLayoutSubviews() {
        super.viewWillLayoutSubviews()
        if let layout = collectionView.collectionViewLayout as? UICollectionViewFlowLayout {
            updateLayout(layout: layout)
        }
    }
    
    private func updateLayout(layout: UICollectionViewFlowLayout) {
        let screenWidth = view.bounds.width
        let isPortrait = screenWidth < view.bounds.height
        
        let itemsPerRow: CGFloat = isPortrait ? 2 : 3
        let sectionInset: CGFloat = 16
        let minimumInteritemSpacing: CGFloat = 10
        let minimumLineSpacing: CGFloat = 16
        
        let totalHorizontalSpacing = (itemsPerRow - 1) * minimumInteritemSpacing
        let availableWidth = screenWidth - (sectionInset * 2) - totalHorizontalSpacing
        
        let itemWidth = floor(availableWidth / itemsPerRow)
        let itemHeight = itemWidth * 1.62
        
        layout.itemSize = CGSize(width: itemWidth, height: itemHeight)
        layout.minimumLineSpacing = minimumLineSpacing
        layout.minimumInteritemSpacing = minimumInteritemSpacing
        layout.sectionInset = UIEdgeInsets(
            top: sectionInset,
            left: sectionInset,
            bottom: sectionInset,
            right: sectionInset
        )
        
        layout.invalidateLayout()
    }
    
    private func setupUI() {
        view.backgroundColor = UIColor(hex: "#F6F6F6")
        title = "Hello, Sneakerhead!"
        
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        
        collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.backgroundColor = UIColor(hex: "#F6F6F6")
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.register(
            SneakerCell.self,
            forCellWithReuseIdentifier: SneakerCell.identifier
        )
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(collectionView)
        
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        
        updateLayout(layout: layout)
    }
    
    private func updateItemCountsFromCart() {
        for (index, _) in items.enumerated() {
            itemCounts[index] = CartItemCount()
        }
        
        let cartItems = CartStorage.shared.items
        for cartItem in cartItems {
            if cartItem.id < items.count {
                itemCounts[cartItem.id] = CartItemCount(quantity: cartItem.quantity, isInCart: cartItem.quantity > 0)
            }
        }
        
        collectionView.reloadData()
    }
}

extension CatalogViewController: UICollectionViewDataSource, UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        items.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: SneakerCell.identifier,
            for: indexPath
        ) as! SneakerCell
        
        let model = items[indexPath.item]
        let itemCount = itemCounts[indexPath.item] ?? CartItemCount()
        
        cell.configure(
            model: model,
            id: indexPath.item,
            quantity: itemCount.quantity,
            isInCart: itemCount.isInCart
        )
        
        cell.onAddTap = { [weak self] model, id in
            guard let self = self else { return }
            
            let currentCount = self.itemCounts[id] ?? CartItemCount()
            
            if currentCount.isInCart && currentCount.quantity > 0 {
                if let index = CartStorage.shared.items.firstIndex(where: { $0.id == id }) {
                    if CartStorage.shared.items[index].quantity > 1 {
                        CartStorage.shared.items[index].quantity -= 1
                        self.itemCounts[id] = CartItemCount(
                            quantity: CartStorage.shared.items[index].quantity,
                            isInCart: CartStorage.shared.items[index].quantity > 0
                        )
                    } else {
                        CartStorage.shared.items.remove(at: index)
                        self.itemCounts[id] = CartItemCount()
                    }
                    
                    if let cell = collectionView.cellForItem(at: IndexPath(item: id, section: 0)) as? SneakerCell {
                        let newCount = self.itemCounts[id] ?? CartItemCount()
                        cell.updateButtonState(
                            quantity: newCount.quantity,
                            isInCart: newCount.isInCart
                        )
                    }
                    
                    NotificationCenter.default.post(name: .cartUpdated, object: nil)
                }
            } else {
                let item = CartItemModel(
                    id: id,
                    title: model.brand,
                    subtitle: model.title,
                    price: model.price,
                    imageName: model.image,
                    quantity: 1
                )
                
                if let index = CartStorage.shared.items.firstIndex(where: { $0.id == id }) {
                    CartStorage.shared.items[index].quantity += 1
                    self.itemCounts[id] = CartItemCount(
                        quantity: CartStorage.shared.items[index].quantity,
                        isInCart: true
                    )
                } else {
                    CartStorage.shared.add(item: item)
                    self.itemCounts[id] = CartItemCount(quantity: 1, isInCart: true)
                }
                
                if let cell = collectionView.cellForItem(at: IndexPath(item: id, section: 0)) as? SneakerCell {
                    let newCount = self.itemCounts[id] ?? CartItemCount()
                    cell.updateButtonState(
                        quantity: newCount.quantity,
                        isInCart: newCount.isInCart
                    )
                }
                
                NotificationCenter.default.post(name: .cartUpdated, object: nil)
            }
        }
        
        return cell
    }
}
