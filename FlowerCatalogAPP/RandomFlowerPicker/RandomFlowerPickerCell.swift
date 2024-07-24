//
//  RandomFlowerPickerCell.swift
//  FlowerCatalogAPP
//
//  Created by Nini Bardavelidze on 22.07.24.
//

import UIKit

final class RandomFlowerPickerCell: UICollectionViewCell {
    // MARK: - Properties
    static let reuseIdentifier = "RandomFlowerPickerCell"
    var onButtonTapped: (() -> Void)?
    var onSeeDetailsTapped: ((Flower) -> Void)?
    private var flower: Flower?

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.boldSystemFont(ofSize: 24)
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "თაიგულის ამომრჩევი"
        label.textAlignment = .center
        label.textColor = .black
        return label
    }()

    private let imageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.backgroundColor = UIColor.clear
        imageView.layer.cornerRadius = 150
        imageView.clipsToBounds = true
        return imageView
    }()

    private let promptLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 18)
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "დააჭირე ქვემოთ ღილაკს რომ ნახო შენი ბედისწერა თაიგული"
        label.textAlignment = .center
        label.textColor = .black
        label.numberOfLines = 2
        return label
    }()

    private let flowerNameLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.boldSystemFont(ofSize: 22)
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textAlignment = .center
        return label
    }()

    private let detailsLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 18)
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textColor = .gray
        label.textAlignment = .center
        label.numberOfLines = 4
        label.lineBreakMode = .byTruncatingTail
        return label
    }()

    private let seeDetailsButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("დეტალების ნახვა", for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.backgroundColor = .white
        button.setTitleColor(UIColor.systemPink, for: .normal)
        button.layer.cornerRadius = 10
        button.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        button.isHidden = true
        return button
    }()

    private let button: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("ამოირჩიე", for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.backgroundColor = .white
        button.setTitleColor(UIColor.systemPink, for: .normal)
        button.layer.cornerRadius = 10
        button.titleLabel?.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        return button
    }()

    private let activityIndicator: UIActivityIndicatorView = {
        let indicator = UIActivityIndicatorView(style: .large)
        indicator.translatesAutoresizingMaskIntoConstraints = false
        indicator.hidesWhenStopped = true
        return indicator
    }()

    // MARK: - Initializers
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
        setupButtonAction()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - UI Setup
    private func setupUI() {
        addSubviews()
        setupConstraints()
    }

    private func addSubviews() {
        contentView.addSubview(titleLabel)
        contentView.addSubview(imageView)
        contentView.addSubview(flowerNameLabel)
        contentView.addSubview(detailsLabel)
        contentView.addSubview(seeDetailsButton)
        contentView.addSubview(button)
        contentView.addSubview(promptLabel)
        contentView.addSubview(activityIndicator)
    }

    private func setupButtonAction() {
        button.addAction(UIAction { [weak self] _ in
            self?.onButtonTapped?()
            self?.startLoadingAnimation()
        }, for: .touchUpInside)

        seeDetailsButton.addAction(UIAction { [weak self] _ in
            guard let flower = self?.flower else { return }
            self?.onSeeDetailsTapped?(flower)
        }, for: .touchUpInside)
    }

    // MARK: - Setup Constraints
    private func setupConstraints() {
        setupTitleLabelConstraints()
        setupImageViewConstraints()
        setupFlowerNameLabelConstraints()
        setupDetailsLabelConstraints()
        setupPromptLabelConstraints()
        setupButtonConstraints()
        setupSeeDetailsButtonConstraints()
        setupActivityIndicatorConstraints()
    }

    private func setupTitleLabelConstraints() {
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20)
        ])
    }

    private func setupImageViewConstraints() {
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 30),
            imageView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            imageView.widthAnchor.constraint(equalToConstant: 300),
            imageView.heightAnchor.constraint(equalToConstant: 300)
        ])
    }

    private func setupFlowerNameLabelConstraints() {
        NSLayoutConstraint.activate([
            flowerNameLabel.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 30),
            flowerNameLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            flowerNameLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20)
        ])
    }

    private func setupDetailsLabelConstraints() {
        NSLayoutConstraint.activate([
            detailsLabel.topAnchor.constraint(equalTo: flowerNameLabel.bottomAnchor, constant: 25),
            detailsLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            detailsLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20)
        ])
    }

    private func setupPromptLabelConstraints() {
        NSLayoutConstraint.activate([
            promptLabel.topAnchor.constraint(equalTo: detailsLabel.bottomAnchor, constant: 10),
            promptLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            promptLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20)
        ])
    }

    private func setupButtonConstraints() {
        NSLayoutConstraint.activate([
            button.topAnchor.constraint(equalTo: promptLabel.bottomAnchor, constant: 10),
            button.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            button.widthAnchor.constraint(equalTo: contentView.widthAnchor, multiplier: 0.8),
            button.heightAnchor.constraint(equalToConstant: 60)
        ])
    }

    private func setupSeeDetailsButtonConstraints() {
        NSLayoutConstraint.activate([
            seeDetailsButton.topAnchor.constraint(equalTo: button.bottomAnchor, constant: 5),
            seeDetailsButton.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            seeDetailsButton.widthAnchor.constraint(equalTo: contentView.widthAnchor, multiplier: 0.8),
            seeDetailsButton.heightAnchor.constraint(equalToConstant: 60)
        ])
    }

    private func setupActivityIndicatorConstraints() {
        NSLayoutConstraint.activate([
            activityIndicator.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            activityIndicator.centerYAnchor.constraint(equalTo: contentView.centerYAnchor)
        ])
    }

    // MARK: - Loading Animation
    private func startLoadingAnimation() {
        activityIndicator.startAnimating()
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) { [weak self] in
            self?.activityIndicator.stopAnimating()
        }
    }

    // MARK: - Configuration
    func configure(with flower: Flower?) {
        self.flower = flower
        if let flower = flower {
            flowerNameLabel.text = flower.name
            detailsLabel.text = flower.details.split(separator: " ").prefix(20).joined(separator: " ") + "."
            loadImage(from: flower.picture)
            button.setTitle("სცადე კიდევ ერთხელ", for: .normal)
            promptLabel.isHidden = true
            seeDetailsButton.isHidden = false
        } else {
            flowerNameLabel.text = nil
            detailsLabel.text = nil
            imageView.image = UIImage(systemName: "questionmark.circle")
            button.setTitle("ამოირჩიე", for: .normal)
            promptLabel.isHidden = false
            seeDetailsButton.isHidden = true
        }
    }

    private func loadImage(from urlString: String) {
        guard let url = URL(string: urlString) else {
            imageView.image = UIImage(systemName: "photo")
            return
        }

        URLSession.shared.dataTask(with: url) { data, response, error in
            if let data = data, let image = UIImage(data: data) {
                DispatchQueue.main.async {
                    self.imageView.image = image
                }
            } else {
                DispatchQueue.main.async {
                    self.imageView.image = UIImage(systemName: "photo")
                }
            }
        }.resume()
    }
}












