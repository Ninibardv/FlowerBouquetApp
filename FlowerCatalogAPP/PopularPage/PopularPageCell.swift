//
//  PopularPageCell.swift
//  FlowerCatalogAPP
//
//  Created by Nini Bardavelidze on 21.07.24.
//

import UIKit

final class PopularPageCell: UICollectionViewCell {
    // MARK: - Properties
    static let reuseIdentifier = "PopularPageCell"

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
        label.font = UIFont.boldSystemFont(ofSize: 18)
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textColor = .black
        return label
    }()
    
    private let detailsLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 14)
        label.textColor = .gray
        label.numberOfLines = 2
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    // MARK: - Initializers
    override init(frame: CGRect) {
        super.init(frame: frame)
        contentView.layer.cornerRadius = 8
        contentView.layer.masksToBounds = true
        
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - UI Setup
    private func setupUI() {
        addSubviews()
        setupConstraints()
        addInnerShadow()
    }

    private func addSubviews() {
        contentView.addSubview(imageView)
        contentView.addSubview(nameLabel)
        contentView.addSubview(detailsLabel)
    }

    // MARK: - Setup Constraints
    private func setupConstraints() {
        setupImageViewConstraints()
        setupNameLabelConstraints()
        setupDetailsLabelConstraints()
    }

    private func setupImageViewConstraints() {
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: contentView.topAnchor),
            imageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            imageView.heightAnchor.constraint(equalTo: contentView.widthAnchor)
        ])
    }

    private func setupNameLabelConstraints() {
        NSLayoutConstraint.activate([
            nameLabel.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 4),
            nameLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 8),
            nameLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8)
        ])
    }

    private func setupDetailsLabelConstraints() {
        NSLayoutConstraint.activate([
            detailsLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 2),
            detailsLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 8),
            detailsLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8),
            detailsLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -4)
        ])
    }
    
    // MARK: - Configuration
    func configure(with flower: Flower) {
        nameLabel.text = flower.name
        detailsLabel.text = flower.details
        loadImage(from: flower.picture)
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

    // MARK: - Inner Shadow
    private func addInnerShadow() {
        let shadowLayer = CAShapeLayer()
        shadowLayer.frame = bounds
        let path = UIBezierPath(rect: bounds.insetBy(dx: -5, dy: -5))
        let cutout = UIBezierPath(rect: bounds).reversing()
        path.append(cutout)
        
        shadowLayer.shadowPath = path.cgPath
        shadowLayer.masksToBounds = true
        shadowLayer.shadowColor = UIColor.black.cgColor
        shadowLayer.shadowOffset = CGSize(width: 0, height: 0)
        shadowLayer.shadowOpacity = 0.2
        shadowLayer.shadowRadius = 8
        shadowLayer.fillRule = .evenOdd
        
        contentView.layer.addSublayer(shadowLayer)
    }
}



