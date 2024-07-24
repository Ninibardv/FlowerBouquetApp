//
//  FlowerCareTipsCell.swift
//  FlowerCatalogAPP
//
//  Created by Nini Bardavelidze on 23.07.24.
//

import UIKit

final class FlowerCareTipsCell: UITableViewCell {

    // MARK: - Properties
    private let tipImageView = UIImageView()
    private let titleLabel = UILabel()
    private let tipLabel = UILabel()
    private let containerView = UIView()

    // MARK: - Initializers
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupViews()
        setupLayout()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Setup Views
    private func setupViews() {
        containerView.layer.cornerRadius = 10
        containerView.layer.masksToBounds = true
        contentView.addSubview(containerView)
        
        tipImageView.contentMode = .scaleAspectFill
        tipImageView.clipsToBounds = true
        tipImageView.layer.cornerRadius = 10
        tipImageView.layer.masksToBounds = true
        containerView.addSubview(tipImageView)

        titleLabel.font = UIFont.systemFont(ofSize: 20)
        titleLabel.numberOfLines = 0
        titleLabel.textAlignment = .center
        containerView.addSubview(titleLabel)

        tipLabel.font = UIFont.systemFont(ofSize: 16)
        tipLabel.textColor = .gray
        tipLabel.numberOfLines = 0
        tipLabel.textAlignment = .center
        containerView.addSubview(tipLabel)

        let selectedBackgroundView = UIView()
        selectedBackgroundView.backgroundColor = UIColor.systemPink.withAlphaComponent(0.3)
        self.selectedBackgroundView = selectedBackgroundView
    }

    // MARK: - Setup Layout
    private func setupLayout() {
        setupContainerViewConstraints()
        setupTipImageViewConstraints()
        setupTitleLabelConstraints()
        setupTipLabelConstraints()
    }

    private func setupContainerViewConstraints() {
        containerView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 10),
            containerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 10),
            containerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -10),
            containerView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -10)
        ])
    }

    private func setupTipImageViewConstraints() {
        tipImageView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            tipImageView.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 10),
            tipImageView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 10),
            tipImageView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -10),
            tipImageView.heightAnchor.constraint(equalToConstant: 250)
        ])
    }

    private func setupTitleLabelConstraints() {
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: tipImageView.bottomAnchor, constant: 20),
            titleLabel.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 10),
            titleLabel.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -10)
        ])
    }

    private func setupTipLabelConstraints() {
        tipLabel.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            tipLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 5),
            tipLabel.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 10),
            tipLabel.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -10),
            tipLabel.bottomAnchor.constraint(equalTo: containerView.bottomAnchor, constant: -10)
        ])
    }

    // MARK: - Configuration
    func configure(with tip: FlowerCareTip) {
        tipImageView.image = UIImage(named: tip.picture)
        titleLabel.text = tip.title
        tipLabel.text = tip.tip
    }
}





