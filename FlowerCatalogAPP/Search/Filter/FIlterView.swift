//
//  FIlterView.swift
//  FlowerCatalogAPP
//
//  Created by Nini Bardavelidze on 24.07.24.
//

import UIKit

// MARK: - FilterSectionView
final class FilterSectionView: UIView {
    // MARK: - Properties
    private let title: String
    private let options: [String]
    private var selectedOptions: Set<String>
    private var updateSelectedOptions: (Set<String>) -> Void
    
    private let stackView = UIStackView()
    
    // MARK: - Initializer
    init(title: String, options: [String], selectedOptions: Set<String>, updateSelectedOptions: @escaping (Set<String>) -> Void) {
        self.title = title
        self.options = options
        self.selectedOptions = selectedOptions
        self.updateSelectedOptions = updateSelectedOptions
        super.init(frame: .zero)
        setupUI()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - UI Setup
    private func setupUI() {
        let label = UILabel()
        label.text = title
        label.font = UIFont.boldSystemFont(ofSize: 16)
        
        stackView.axis = .vertical
        stackView.spacing = 10
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        addSubview(label)
        addSubview(stackView)
        
        for option in options {
            let button = UIButton(type: .system)
            button.setTitle(option, for: .normal)
            button.setTitleColor(.black, for: .normal)
            button.layer.borderWidth = 1
            button.layer.borderColor = UIColor.lightGray.cgColor
            button.layer.cornerRadius = 5
            button.backgroundColor = selectedOptions.contains(option) ? .systemPink : .white
            button.setTitleColor(selectedOptions.contains(option) ? .white : .black, for: .normal)
            button.addAction(UIAction { [weak self] _ in
                guard let self = self else { return }
                if self.selectedOptions.contains(option) {
                    self.selectedOptions.remove(option)
                } else {
                    self.selectedOptions.insert(option)
                }
                self.updateSelectedOptions(self.selectedOptions)
                self.updateButtonAppearance(button, isSelected: self.selectedOptions.contains(option))
            }, for: .touchUpInside)
            stackView.addArrangedSubview(button)
        }
    }
    
    private func setupConstraints() {
        stackView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: topAnchor, constant: 20),
            stackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            stackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            stackView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -20)
        ])
    }
    
    private func updateButtonAppearance(_ button: UIButton, isSelected: Bool) {
        button.backgroundColor = isSelected ? .systemPink : .white
        button.setTitleColor(isSelected ? .white : .black, for: .normal)
    }
    
    // MARK: - Public Methods
    func updateSelectedOptions(_ newSelectedOptions: Set<String>) {
        selectedOptions = newSelectedOptions
        for case let button as UIButton in stackView.arrangedSubviews {
            let title = button.title(for: .normal) ?? ""
            updateButtonAppearance(button, isSelected: selectedOptions.contains(title))
        }
    }
}

