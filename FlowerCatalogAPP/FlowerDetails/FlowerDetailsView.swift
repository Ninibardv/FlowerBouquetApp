//
//  FlowerDetailsView.swift
//  FlowerCatalogAPP
//
//  Created by Nini Bardavelidze on 24.07.24.
//

import UIKit

final class FlowerDetailsView: UIView {
    // MARK: - Properties
    var isExpanded = false

    // MARK: - UI Components
    let scrollView: UIScrollView = {
        let scrollView = UIScrollView()
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        return scrollView
    }()

    let contentView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .white
        return view
    }()

    let imageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.layer.cornerRadius = 8
        imageView.layer.masksToBounds = true
        return imageView
    }()

    let nameLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.boldSystemFont(ofSize: 22)
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textAlignment = .center
        return label
    }()

    let detailsLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 16)
        label.textColor = .gray
        label.numberOfLines = 5
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    let seeMoreButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("See More", for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    let cardView: UIView = {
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

    let colorIcon: UIImageView = {
        let imageView = UIImageView(image: UIImage(systemName: "paintpalette"))
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()

    let colorLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 15)
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    let lengthIcon: UIImageView = {
        let imageView = UIImageView(image: UIImage(systemName: "ruler"))
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()

    let lengthLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 15)
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    let looksBestWithIcon: UIImageView = {
        let imageView = UIImageView(image: UIImage(systemName: "leaf"))
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()

    let looksBestWithLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 15)
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    let lifespanIcon: UIImageView = {
        let imageView = UIImageView(image: UIImage(systemName: "clock"))
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()

    let lifespanLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 15)
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    // MARK: - Initializer
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
        setupConstraints()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - UI Setup
    private func setupUI() {
        backgroundColor = .white
        addSubviews()
    }

    private func addSubviews() {
        addSubview(scrollView)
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
    }

    // MARK: - Constraints Setup
    private func setupConstraints() {
        setupScrollViewConstraints()
        setupContentViewConstraints()
        setupImageViewConstraints()
        setupNameLabelConstraints()
        setupDetailsLabelConstraints()
        setupSeeMoreButtonConstraints()
        setupCardViewConstraints()
        setupColorIconConstraints()
        setupColorLabelConstraints()
        setupLengthIconConstraints()
        setupLengthLabelConstraints()
        setupLooksBestWithIconConstraints()
        setupLooksBestWithLabelConstraints()
        setupLifespanIconConstraints()
        setupLifespanLabelConstraints()
    }

    private func setupScrollViewConstraints() {
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }

    private func setupContentViewConstraints() {
        NSLayoutConstraint.activate([
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor)
        ])
    }

    private func setupImageViewConstraints() {
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            imageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            imageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            imageView.heightAnchor.constraint(equalToConstant: 300)
        ])
    }

    private func setupNameLabelConstraints() {
        NSLayoutConstraint.activate([
            nameLabel.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 20),
            nameLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            nameLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20)
        ])
    }

    private func setupDetailsLabelConstraints() {
        NSLayoutConstraint.activate([
            detailsLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 20),
            detailsLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            detailsLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20)
        ])
    }

    private func setupSeeMoreButtonConstraints() {
        NSLayoutConstraint.activate([
            seeMoreButton.topAnchor.constraint(equalTo: detailsLabel.bottomAnchor, constant: 10),
            seeMoreButton.centerXAnchor.constraint(equalTo: contentView.centerXAnchor)
        ])
    }

    private func setupCardViewConstraints() {
        NSLayoutConstraint.activate([
            cardView.topAnchor.constraint(equalTo: seeMoreButton.bottomAnchor, constant: 20),
            cardView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            cardView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            cardView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20)
        ])
    }

    private func setupColorIconConstraints() {
        NSLayoutConstraint.activate([
            colorIcon.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 20),
            colorIcon.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 20),
            colorIcon.widthAnchor.constraint(equalToConstant: 24),
            colorIcon.heightAnchor.constraint(equalToConstant: 24)
        ])
    }

    private func setupColorLabelConstraints() {
        NSLayoutConstraint.activate([
            colorLabel.centerYAnchor.constraint(equalTo: colorIcon.centerYAnchor),
            colorLabel.leadingAnchor.constraint(equalTo: colorIcon.trailingAnchor, constant: 10),
            colorLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -20)
        ])
    }

    private func setupLengthIconConstraints() {
        NSLayoutConstraint.activate([
            lengthIcon.topAnchor.constraint(equalTo: colorIcon.bottomAnchor, constant: 20),
            lengthIcon.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 20),
            lengthIcon.widthAnchor.constraint(equalToConstant: 24),
            lengthIcon.heightAnchor.constraint(equalToConstant: 24)
        ])
    }

    private func setupLengthLabelConstraints() {
        NSLayoutConstraint.activate([
            lengthLabel.centerYAnchor.constraint(equalTo: lengthIcon.centerYAnchor),
            lengthLabel.leadingAnchor.constraint(equalTo: lengthIcon.trailingAnchor, constant: 10),
            lengthLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -20)
        ])
    }

    private func setupLooksBestWithIconConstraints() {
        NSLayoutConstraint.activate([
            looksBestWithIcon.topAnchor.constraint(equalTo: lengthIcon.bottomAnchor, constant: 20),
            looksBestWithIcon.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 20),
            looksBestWithIcon.widthAnchor.constraint(equalToConstant: 24),
            looksBestWithIcon.heightAnchor.constraint(equalToConstant: 24)
        ])
    }

    private func setupLooksBestWithLabelConstraints() {
        NSLayoutConstraint.activate([
            looksBestWithLabel.centerYAnchor.constraint(equalTo: looksBestWithIcon.centerYAnchor),
            looksBestWithLabel.leadingAnchor.constraint(equalTo: looksBestWithIcon.trailingAnchor, constant: 10),
            looksBestWithLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -20)
        ])
    }

    private func setupLifespanIconConstraints() {
        NSLayoutConstraint.activate([
            lifespanIcon.topAnchor.constraint(equalTo: looksBestWithIcon.bottomAnchor, constant: 20),
            lifespanIcon.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 20),
            lifespanIcon.widthAnchor.constraint(equalToConstant: 24),
            lifespanIcon.heightAnchor.constraint(equalToConstant: 24)
        ])
    }

    private func setupLifespanLabelConstraints() {
        NSLayoutConstraint.activate([
            lifespanLabel.centerYAnchor.constraint(equalTo: lifespanIcon.centerYAnchor),
            lifespanLabel.leadingAnchor.constraint(equalTo: lifespanIcon.trailingAnchor, constant: 10),
            lifespanLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -20),
            lifespanLabel.bottomAnchor.constraint(equalTo: cardView.bottomAnchor, constant: -20)
        ])
    }
}

