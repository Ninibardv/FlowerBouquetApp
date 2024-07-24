//
//  FilterViewController.swift
//  FlowerCatalogAPP
//
//  Created by Nini Bardavelidze on 23.07.24.
//

import UIKit

// MARK: - FilterViewController
final class FilterViewController: UIViewController {
    // MARK: - Properties
    weak var delegate: FilterViewControllerDelegate?

    private let colorOptions = ["წითელი", "ყვითელი", "იასმანისფერი", "ლურჯი", "ვარდისფერი", "თეთრი", "ნარინჯისფერი"]
    private var selectedColor = Set<String>()
    
    private let scrollView = UIScrollView()
    private let stackView = UIStackView()
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupUI()
        setupConstraints()
    }

    // MARK: - UI Setup
    private func setupUI() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.spacing = 20
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(scrollView)
        scrollView.addSubview(stackView)
        
        addFilterSection(title: "ფერით ფილტრაცია", options: colorOptions, selectedOptions: selectedColor) { [weak self] updatedOptions in
            self?.selectedColor = updatedOptions
        }
        
        let buttonStack = UIStackView()
        buttonStack.axis = .horizontal
        buttonStack.spacing = 20
        buttonStack.translatesAutoresizingMaskIntoConstraints = false
        
        let resetButton = UIButton(type: .system)
        resetButton.setTitle("გასუფთავება", for: .normal)
        resetButton.setTitleColor(.systemPink, for: .normal)
        resetButton.layer.borderWidth = 1
        resetButton.layer.borderColor = UIColor.systemPink.cgColor
        resetButton.layer.cornerRadius = 5
        resetButton.backgroundColor = .white
        resetButton.titleLabel?.font = UIFont.systemFont(ofSize: 18)
        resetButton.addAction(UIAction { [weak self] _ in
            self?.resetFilters()
        }, for: .touchUpInside)
        
        let applyButton = UIButton(type: .system)
        applyButton.setTitle("ფილტრაცია", for: .normal)
        applyButton.backgroundColor = .systemPink
        applyButton.setTitleColor(.white, for: .normal)
        applyButton.layer.cornerRadius = 5
        applyButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        applyButton.addAction(UIAction { [weak self] _ in
            self?.applyFilters()
        }, for: .touchUpInside)
        
        buttonStack.addArrangedSubview(resetButton)
        buttonStack.addArrangedSubview(applyButton)
        
        stackView.addArrangedSubview(buttonStack)
        
        NSLayoutConstraint.activate([
            resetButton.widthAnchor.constraint(equalTo: applyButton.widthAnchor, multiplier: 0.6), 
            applyButton.heightAnchor.constraint(equalToConstant: 50),
            resetButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }

    // MARK: - Constraints Setup
    private func setupConstraints() {
        setupScrollViewConstraints()
        setupStackViewConstraints()
    }
    
    private func setupScrollViewConstraints() {
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    private func setupStackViewConstraints() {
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: scrollView.topAnchor, constant: 20),
            stackView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor, constant: 20),
            stackView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor, constant: -20),
            stackView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor, constant: -20),
            stackView.widthAnchor.constraint(equalTo: scrollView.widthAnchor, constant: -40)
        ])
    }
    
    // MARK: - Helper Methods
    private func addFilterSection(title: String, options: [String], selectedOptions: Set<String>, updateSelectedOptions: @escaping (Set<String>) -> Void) {
        let label = UILabel()
        label.text = title
        label.font = UIFont.boldSystemFont(ofSize: 16)
        
        let buttonStack = UIStackView()
        buttonStack.axis = .vertical
        buttonStack.spacing = 10
        buttonStack.translatesAutoresizingMaskIntoConstraints = false
        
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
                if self.selectedColor.contains(option) {
                    self.selectedColor.remove(option)
                } else {
                    self.selectedColor.insert(option)
                }
                updateSelectedOptions(self.selectedColor)
                self.updateButtonAppearance(button, isSelected: self.selectedColor.contains(option))
            }, for: .touchUpInside)
            buttonStack.addArrangedSubview(button)
        }
        
        stackView.addArrangedSubview(label)
        stackView.addArrangedSubview(buttonStack)
    }
    
    private func updateButtonAppearance(_ button: UIButton, isSelected: Bool) {
        button.backgroundColor = isSelected ? .systemPink : .white
        button.setTitleColor(isSelected ? .white : .black, for: .normal)
    }
    
    private func resetFilters() {
        selectedColor.removeAll()
        
        for subview in stackView.arrangedSubviews {
            if let stack = subview as? UIStackView, stack.axis == .vertical {
                for case let button as UIButton in stack.arrangedSubviews {
                    button.backgroundColor = .white
                    button.setTitleColor(.black, for: .normal)
                }
            }
        }
    }
    
    private func applyFilters() {
        delegate?.applyFilters(color: Array(selectedColor))
        navigationController?.popViewController(animated: true)
    }
}










