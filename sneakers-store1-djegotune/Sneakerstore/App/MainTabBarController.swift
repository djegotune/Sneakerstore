import UIKit

final class MainTabBarController: UITabBarController {
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTabs()
        setupBadge()
    }

    private func setupTabs() {
        let catalogVC = CatalogViewController()
        let catalogNav = UINavigationController(rootViewController: catalogVC)
        catalogNav.tabBarItem = UITabBarItem(
            title: "Catalog",
            image: UIImage(systemName: "square.grid.2x2"),
            tag: 0
        )
        
        let cartVC = CartViewController()
        let cartNav = UINavigationController(rootViewController: cartVC)
        cartNav.tabBarItem = UITabBarItem(
            title: "Cart",
            image: UIImage(systemName: "cart"),
            tag: 1
        )
        
        let profileVC = ProfileViewController()
        let profileNav = UINavigationController(rootViewController: profileVC)
        profileNav.tabBarItem = UITabBarItem(
            title: "Profile",
            image: UIImage(systemName: "person"),
            tag: 2
        )

        viewControllers = [catalogNav, cartNav, profileNav]
        
        catalogNav.tabBarItem.title = "Catalog"
        cartNav.tabBarItem.title = "Cart"
        profileNav.tabBarItem.title = "Profile"
    }

    private func setupBadge() {
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(updateBadge),
            name: .cartUpdated,
            object: nil
        )
        updateBadge()
    }

    @objc private func updateBadge() {
        let count = CartStorage.shared.totalCount()
        let cartTab = tabBar.items?[1]
        cartTab?.badgeValue = count > 0 ? "\(count)" : nil
    }
}
