import UIKit

final class PageView: UIView {
    let backgroundImageView = UIImageView()
    let sheetView = UIView()
    let pageControl = UIPageControl()
    let titleLabel = UILabel()
    let subtitleLabel = UILabel()
    let nextButton = MainButton()

    func setup() {
        backgroundColor = .white
        backgroundImageView.contentMode = .scaleAspectFill
        backgroundImageView.clipsToBounds = true
        
        sheetView.backgroundColor = UIColor.black.withAlphaComponent(0.5)
        sheetView.layer.cornerRadius = 12
        sheetView.clipsToBounds = true
        
        pageControl.numberOfPages = 3
        pageControl.currentPageIndicatorTintColor = .white
        pageControl.pageIndicatorTintColor = UIColor.white.withAlphaComponent(0.4)
        pageControl.isUserInteractionEnabled = false
        
        titleLabel.font = .systemFont(ofSize: 28, weight: .bold)
        titleLabel.textColor = .white
        titleLabel.textAlignment = .center
        
        subtitleLabel.font = .systemFont(ofSize: 17)
        subtitleLabel.textColor = .white
        subtitleLabel.textAlignment = .center
        subtitleLabel.numberOfLines = 0
        
        nextButton.setup(title: "Next")
        
        addSubview(backgroundImageView)
        addSubview(sheetView)
        sheetView.addSubview(pageControl)
        sheetView.addSubview(titleLabel)
        sheetView.addSubview(subtitleLabel)
        sheetView.addSubview(nextButton)

        [
            backgroundImageView,
            sheetView,
            pageControl,
            titleLabel,
            subtitleLabel,
            nextButton
        ].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }

        NSLayoutConstraint.activate([
            backgroundImageView.topAnchor.constraint(equalTo: topAnchor),
            backgroundImageView.bottomAnchor.constraint(equalTo: bottomAnchor),
            backgroundImageView.leadingAnchor.constraint(equalTo: leadingAnchor),
            backgroundImageView.trailingAnchor.constraint(equalTo: trailingAnchor),

            sheetView.leadingAnchor.constraint(equalTo: leadingAnchor),
            sheetView.trailingAnchor.constraint(equalTo: trailingAnchor),
            sheetView.bottomAnchor.constraint(equalTo: bottomAnchor),
            sheetView.heightAnchor.constraint(equalToConstant: 288),

            pageControl.topAnchor.constraint(equalTo: sheetView.topAnchor, constant: 32),
            pageControl.centerXAnchor.constraint(equalTo: sheetView.centerXAnchor),

            titleLabel.topAnchor.constraint(equalTo: pageControl.bottomAnchor, constant: 40),
            titleLabel.leadingAnchor.constraint(equalTo: sheetView.leadingAnchor, constant: 16),
            titleLabel.trailingAnchor.constraint(equalTo: sheetView.trailingAnchor, constant: -16),

            subtitleLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 16),
            subtitleLabel.leadingAnchor.constraint(equalTo: sheetView.leadingAnchor, constant: 16),
            subtitleLabel.trailingAnchor.constraint(equalTo: sheetView.trailingAnchor, constant: -16),

            nextButton.bottomAnchor.constraint(equalTo: sheetView.bottomAnchor, constant: -24),
            nextButton.leadingAnchor.constraint(equalTo: sheetView.leadingAnchor, constant: 16),
            nextButton.trailingAnchor.constraint(equalTo: sheetView.trailingAnchor, constant: -16),
            nextButton.heightAnchor.constraint(equalToConstant: 54)
        ])
    }

    func configure(model: PageModel, index: Int) {
        backgroundImageView.image = UIImage(named: model.backgroundImage)
        titleLabel.text = model.title
        subtitleLabel.text = model.subtitle
        pageControl.currentPage = index
    }
}
