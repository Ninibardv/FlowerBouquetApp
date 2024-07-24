//
//  FlowerDetailsViewController.swift
//  FlowerCatalogAPP
//
//  Created by Nini Bardavelidze on 21.07.24.
//

import UIKit

final class FlowerDetailsViewController: UIViewController {
    // MARK: - Properties
    private let viewModel: FlowerDetailsViewModel
    private let detailsView = FlowerDetailsView()

    // MARK: - Initializer
    init(viewModel: FlowerDetailsViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
        view.backgroundColor = .white
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Lifecycle
    override func loadView() {
        view = detailsView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
        setupSeeMoreButtonAction()
        setupBackButton()
    }

    // MARK: - Configuration
    private func configure() {
        detailsView.nameLabel.text = viewModel.name
        detailsView.detailsLabel.text = viewModel.details
        detailsView.colorLabel.text = viewModel.color
        detailsView.lengthLabel.text = viewModel.length
        detailsView.looksBestWithLabel.text = viewModel.looksBestWith
        detailsView.lifespanLabel.text = viewModel.lifespan

        viewModel.fetchImage { [weak self] image in
            DispatchQueue.main.async {
                self?.detailsView.imageView.image = image
            }
        }
    }

    // MARK: - UI Actions
    private func setupSeeMoreButtonAction() {
        detailsView.seeMoreButton.addAction(UIAction { [weak self] _ in
            self?.toggleSeeMore()
        }, for: .touchUpInside)
    }

    private func setupBackButton() {
        if navigationController?.viewControllers.count == 1 {
            let backButton = UIButton(type: .system)
            backButton.setTitle("Back", for: .normal)
            backButton.setTitleColor(.systemPink, for: .normal)
            backButton.translatesAutoresizingMaskIntoConstraints = false
            backButton.addAction(UIAction { [weak self] _ in
                self?.navigationController?.popViewController(animated: true)
            }, for: .touchUpInside)
            
            detailsView.addSubview(backButton)
            NSLayoutConstraint.activate([
                backButton.topAnchor.constraint(equalTo: detailsView.safeAreaLayoutGuide.topAnchor, constant: 10),
                backButton.leadingAnchor.constraint(equalTo: detailsView.leadingAnchor, constant: 10)
            ])
        }
    }

    // MARK: - Toggle See More
    private func toggleSeeMore() {
        detailsView.isExpanded.toggle()
        detailsView.detailsLabel.numberOfLines = detailsView.isExpanded ? 0 : 5
        detailsView.seeMoreButton.setTitle(detailsView.isExpanded ? "ნაკლების ნახვა" : "მეტის ნახვა", for: .normal)
    }
}





