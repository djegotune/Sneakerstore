import UIKit

class IntroViewController: UIViewController {
    private var pageIndex = 0
    private let backgroundImageView = UIImageView()
    private let sheetView = UIView()
    private let pageControl = UIPageControl()
    private let titleLabel = UILabel()
    private let descriptionLabel = UILabel()
    private let buttonContainer = UIView()
    private let nextButton = UIButton()
    
    private let backgrounds = ["background1", "background2", "background3"]
    private let animationDuration: TimeInterval = 0.4
    private let animationSpringDamping: CGFloat = 0.8
    private let animationSpringVelocity: CGFloat = 0.5

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        updateContent()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        addSwipeGestures()
    }

    private func setupUI() {
        view.backgroundColor = .white
        backgroundImageView.translatesAutoresizingMaskIntoConstraints = false
        backgroundImageView.contentMode = .scaleAspectFill
        backgroundImageView.clipsToBounds = true
        view.addSubview(backgroundImageView)

        sheetView.translatesAutoresizingMaskIntoConstraints = false
        sheetView.backgroundColor = UIColor.black.withAlphaComponent(0.5)
        sheetView.layer.cornerRadius = 12
        view.addSubview(sheetView)

        pageControl.numberOfPages = 3
        pageControl.currentPage = 0
        pageControl.pageIndicatorTintColor = UIColor.white.withAlphaComponent(0.4)
        pageControl.currentPageIndicatorTintColor = .white
        pageControl.translatesAutoresizingMaskIntoConstraints = false

        titleLabel.textColor = .white
        titleLabel.font = .systemFont(ofSize: 28, weight: .bold)
        titleLabel.textAlignment = .center
        titleLabel.numberOfLines = 0
        titleLabel.alpha = 1.0
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        descriptionLabel.textColor = .white
        descriptionLabel.font = .systemFont(ofSize: 17)
        descriptionLabel.textAlignment = .center
        descriptionLabel.numberOfLines = 0
        descriptionLabel.alpha = 1.0
        descriptionLabel.translatesAutoresizingMaskIntoConstraints = false

        nextButton.setTitle("Next", for: .normal)
        nextButton.backgroundColor = .black
        nextButton.setTitleColor(.white, for: .normal)
        nextButton.layer.cornerRadius = 28
        nextButton.titleLabel?.font = .systemFont(ofSize: 17, weight: .semibold)
        nextButton.translatesAutoresizingMaskIntoConstraints = false
        nextButton.addTarget(self, action: #selector(nextTapped), for: .touchUpInside)

        buttonContainer.translatesAutoresizingMaskIntoConstraints = false
        nextButton.translatesAutoresizingMaskIntoConstraints = false

        sheetView.addSubview(pageControl)
        sheetView.addSubview(titleLabel)
        sheetView.addSubview(descriptionLabel)
        sheetView.addSubview(nextButton)

        NSLayoutConstraint.activate([
            backgroundImageView.topAnchor.constraint(equalTo: view.topAnchor),
            backgroundImageView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            backgroundImageView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            backgroundImageView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            sheetView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            sheetView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            sheetView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            sheetView.heightAnchor.constraint(equalToConstant: 288),

            pageControl.topAnchor.constraint(equalTo: sheetView.topAnchor, constant: 24),
            pageControl.centerXAnchor.constraint(equalTo: sheetView.centerXAnchor),

            titleLabel.topAnchor.constraint(equalTo: pageControl.bottomAnchor, constant: 40),
            titleLabel.leadingAnchor.constraint(equalTo: sheetView.leadingAnchor, constant: 24),
            titleLabel.trailingAnchor.constraint(equalTo: sheetView.trailingAnchor, constant: -24),

            descriptionLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 16),
            descriptionLabel.leadingAnchor.constraint(equalTo: sheetView.leadingAnchor, constant: 24),
            descriptionLabel.trailingAnchor.constraint(equalTo: sheetView.trailingAnchor, constant: -24),

            nextButton.leadingAnchor.constraint(equalTo: sheetView.leadingAnchor, constant: 16),
            nextButton.trailingAnchor.constraint(equalTo: sheetView.trailingAnchor, constant: -16),
            nextButton.bottomAnchor.constraint(equalTo: sheetView.bottomAnchor, constant: -58),
            nextButton.heightAnchor.constraint(equalToConstant: 54)
        ])
        
        buttonContainer.removeFromSuperview()
    }

    private func updateContent() {
        backgroundImageView.image = UIImage(named: backgrounds[pageIndex])
        pageControl.currentPage = pageIndex
        titleLabel.text = "Best sneakers collection"
        descriptionLabel.text = "Find your style and order in one click"
    }

    private func animateToNextPage() {
        UIView.animate(withDuration: animationDuration / 2, animations: {
            self.titleLabel.alpha = 0
            self.descriptionLabel.alpha = 0
            self.titleLabel.transform = CGAffineTransform(translationX: -30, y: 0)
            self.descriptionLabel.transform = CGAffineTransform(translationX: -30, y: 0)
        }) { _ in
            UIView.transition(
                with: self.backgroundImageView,
                duration: self.animationDuration,
                options: .transitionCrossDissolve,
                animations: {
                    self.backgroundImageView.image = UIImage(named: self.backgrounds[self.pageIndex])
                }
            )
            
            UIView.animate(withDuration: self.animationDuration / 3) {
                self.pageControl.currentPage = self.pageIndex
            }
            
            self.titleLabel.transform = CGAffineTransform(translationX: 30, y: 0)
            self.descriptionLabel.transform = CGAffineTransform(translationX: 30, y: 0)
            
            UIView.animate(
                withDuration: self.animationDuration,
                delay: 0.1,
                usingSpringWithDamping: self.animationSpringDamping,
                initialSpringVelocity: self.animationSpringVelocity,
                options: .curveEaseOut,
                animations: {
                    self.titleLabel.alpha = 1
                    self.descriptionLabel.alpha = 1
                    self.titleLabel.transform = .identity
                    self.descriptionLabel.transform = .identity
                }
            )
        }
    }

    @objc private func nextTapped() {
        UIView.animate(withDuration: 0.1, animations: {
            self.nextButton.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
            self.nextButton.backgroundColor = UIColor.darkGray
        }) { _ in
            UIView.animate(withDuration: 0.1) {
                self.nextButton.transform = .identity
                self.nextButton.backgroundColor = .black
            }
            
            if self.pageIndex < 2 {
                self.pageIndex += 1
                self.animateToNextPage()
            } else {
                UIView.animate(withDuration: 0.3, animations: {
                    self.view.alpha = 0
                    self.view.transform = CGAffineTransform(scaleX: 1.1, y: 1.1)
                }) { _ in
                    self.navigationController?.pushViewController(
                        WelcomeViewController(),
                        animated: false
                    )
                }
            }
        }
    }
    
    private func addSwipeGestures() {
        let swipeLeft = UISwipeGestureRecognizer(target: self, action: #selector(handleSwipe(_:)))
        swipeLeft.direction = .left
        view.addGestureRecognizer(swipeLeft)
        
        let swipeRight = UISwipeGestureRecognizer(target: self, action: #selector(handleSwipe(_:)))
        swipeRight.direction = .right
        view.addGestureRecognizer(swipeRight)
    }
    
    @objc private func handleSwipe(_ gesture: UISwipeGestureRecognizer) {
        if gesture.direction == .left && pageIndex < 2 {
            pageIndex += 1
            animateToNextPage()
        } else if gesture.direction == .right && pageIndex > 0 {
            pageIndex -= 1
            animateToNextPage()
        }
    }
}
