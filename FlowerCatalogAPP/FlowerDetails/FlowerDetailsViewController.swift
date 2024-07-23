//
//  FlowerDetailsViewController.swift
//  FlowerCatalogAPP
//
//  Created by Nini Bardavelidze on 21.07.24.
//

import UIKit

final class FlowerDetailsViewController: UIViewController {
    var flower: Flower

    init(flower: Flower) {
        self.flower = flower
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private let scrollView: UIScrollView = {
        let scrollView = UIScrollView()
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        return scrollView
    }()

    private let contentView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private let imageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.layer.cornerRadius = 8
        imageView.layer.masksToBounds = true
        return imageView
    }()

    private let nameLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.boldSystemFont(ofSize: 22)
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textAlignment = .center
        return label
    }()

    private let detailsLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 16)
        label.textColor = .gray
        label.numberOfLines = 5
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let seeMoreButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("See More", for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    private let cardView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = UIColor(hex: "#F8E2E8")
        view.layer.cornerRadius = 10
        view.layer.shadowColor = UIColor.black.cgColor
        view.layer.shadowOpacity = 0.2
        view.layer.shadowOffset = CGSize(width: 0, height: 2)
        view.layer.shadowRadius = 4
        return view
    }()

    private let colorIcon: UIImageView = {
        let imageView = UIImageView(image: UIImage(systemName: "paintpalette"))
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()

    private let colorLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 15)
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let lengthIcon: UIImageView = {
        let imageView = UIImageView(image: UIImage(systemName: "ruler"))
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()

    private let lengthLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 15)
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let looksBestWithIcon: UIImageView = {
        let imageView = UIImageView(image: UIImage(systemName: "leaf"))
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()

    private let looksBestWithLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 15)
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let lifespanIcon: UIImageView = {
        let imageView = UIImageView(image: UIImage(systemName: "clock"))
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()

    private let lifespanLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 15)
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private var isExpanded = false

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupUI()
        configure()
        navigationItem.hidesBackButton = false
    }

    private func setupUI() {
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        contentView.addSubview(imageView)
        contentView.addSubview(nameLabel)
        contentView.addSubview(detailsLabel)
        contentView.addSubview(seeMoreButton)
        contentView.addSubview(cardView)
        cardView.addSubview(colorIcon)
        cardView.addSubview(colorLabel)
        cardView.addSubview(lengthIcon)
        cardView.addSubview(lengthLabel)
        cardView.addSubview(looksBestWithIcon)
        cardView.addSubview(looksBestWithLabel)
        cardView.addSubview(lifespanIcon)
        cardView.addSubview(lifespanLabel)

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),

            imageView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            imageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            imageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            imageView.heightAnchor.constraint(equalToConstant: 300),

            nameLabel.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 20),
            nameLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            nameLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),

            detailsLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 20),
            detailsLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            detailsLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),

            seeMoreButton.topAnchor.constraint(equalTo: detailsLabel.bottomAnchor, constant: 10),
            seeMoreButton.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),

            cardView.topAnchor.constraint(equalTo: seeMoreButton.bottomAnchor, constant: 20),
            cardView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            cardView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            cardView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20),

            colorIcon.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 20),
            colorIcon.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 20),
            colorIcon.widthAnchor.constraint(equalToConstant: 24),
            colorIcon.heightAnchor.constraint(equalToConstant: 24),

            colorLabel.centerYAnchor.constraint(equalTo: colorIcon.centerYAnchor),
            colorLabel.leadingAnchor.constraint(equalTo: colorIcon.trailingAnchor, constant: 10),
            colorLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -20),

            lengthIcon.topAnchor.constraint(equalTo: colorIcon.bottomAnchor, constant: 20),
            lengthIcon.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 20),
            lengthIcon.widthAnchor.constraint(equalToConstant: 24),
            lengthIcon.heightAnchor.constraint(equalToConstant: 24),

            lengthLabel.centerYAnchor.constraint(equalTo: lengthIcon.centerYAnchor),
            lengthLabel.leadingAnchor.constraint(equalTo: lengthIcon.trailingAnchor, constant: 10),
            lengthLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -20),

            looksBestWithIcon.topAnchor.constraint(equalTo: lengthIcon.bottomAnchor, constant: 20),
            looksBestWithIcon.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 20),
            looksBestWithIcon.widthAnchor.constraint(equalToConstant: 24),
            looksBestWithIcon.heightAnchor.constraint(equalToConstant: 24),

            looksBestWithLabel.centerYAnchor.constraint(equalTo: looksBestWithIcon.centerYAnchor),
            looksBestWithLabel.leadingAnchor.constraint(equalTo: looksBestWithIcon.trailingAnchor, constant: 10),
            looksBestWithLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -20),

            lifespanIcon.topAnchor.constraint(equalTo: looksBestWithIcon.bottomAnchor, constant: 20),
            lifespanIcon.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 20),
            lifespanIcon.widthAnchor.constraint(equalToConstant: 24),
            lifespanIcon.heightAnchor.constraint(equalToConstant: 24),

            lifespanLabel.centerYAnchor.constraint(equalTo: lifespanIcon.centerYAnchor),
            lifespanLabel.leadingAnchor.constraint(equalTo: lifespanIcon.trailingAnchor, constant: 10),
            lifespanLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -20),
            lifespanLabel.bottomAnchor.constraint(equalTo: cardView.bottomAnchor, constant: -20)
        ])

        seeMoreButton.addAction(UIAction { [weak self] _ in
            self?.toggleSeeMore()
        }, for: .touchUpInside)

        if navigationController?.viewControllers.count == 1 {
            let backButton = UIButton(type: .system)
            backButton.setTitle("Back", for: .normal)
            backButton.setTitleColor(.systemPink, for: .normal)
            backButton.translatesAutoresizingMaskIntoConstraints = false
            backButton.addAction(UIAction { [weak self] _ in
                self?.navigationController?.popViewController(animated: true)
            }, for: .touchUpInside)
            
            view.addSubview(backButton)
            NSLayoutConstraint.activate([
                backButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 10),
                backButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 10)
            ])
        }
    }

    private func configure() {
        nameLabel.text = flower.name
        detailsLabel.text = flower.details
        colorLabel.text = "ფერი: \(flower.color)"
        lengthLabel.text = "სიმაღლე: \(flower.length)"
        looksBestWithLabel.text = "კარგად გამოიყურება: \(flower.looksBestWith)"
        lifespanLabel.text = "სიცოცხლის ხანგრძლივობა: \(flower.lifespan)"

        if let url = URL(string: flower.picture) {
            URLSession.shared.dataTask(with: url) { data, _, _ in
                if let data = data {
                    DispatchQueue.main.async {
                        self.imageView.image = UIImage(data: data)
                    }
                }
            }.resume()
        } else {
            imageView.image = UIImage(systemName: "photo")
        }
    }

    private func toggleSeeMore() {
        isExpanded.toggle()
        detailsLabel.numberOfLines = isExpanded ? 0 : 5
        seeMoreButton.setTitle(isExpanded ? "See Less" : "See More", for: .normal)
    }
}


