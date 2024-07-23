//
//  FilterViewController.swift
//  FlowerCatalogAPP
//
//  Created by Nini Bardavelidze on 23.07.24.
//

import UIKit

protocol FilterViewControllerDelegate: AnyObject {
    func applyFilters(color: [String])
}

final class FilterViewController: UIViewController {
    weak var delegate: FilterViewControllerDelegate?
    
    private let colorOptions = ["წითელი", "ყვითელი", "იასამნისფერი", "ლურჯი", "ვარდისფერი", "თეთრი", "ნარინჯისფერი"]
    private var selectedColor = Set<String>()
    
    private let scrollView = UIScrollView()
    private let stackView = UIStackView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupUI()
    }

    private func setupUI() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.spacing = 20
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(scrollView)
        scrollView.addSubview(stackView)
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            stackView.topAnchor.constraint(equalTo: scrollView.topAnchor, constant: 20),
            stackView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor, constant: 20),
            stackView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor, constant: -20),
            stackView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor, constant: -20),
            stackView.widthAnchor.constraint(equalTo: scrollView.widthAnchor, constant: -40)
        ])
        
        addFilterSection(title: "ფერებით გაფილტვრა", options: colorOptions, selectedOptions: selectedColor) { [weak self] updatedOptions in
            self?.selectedColor = updatedOptions
        }
        
        let buttonStack = UIStackView()
        buttonStack.axis = .horizontal
        buttonStack.spacing = 20
        buttonStack.translatesAutoresizingMaskIntoConstraints = false
        
        let resetButton = UIButton(type: .system)
        resetButton.setTitle("გაასუფთავე", for: .normal)
        resetButton.setTitleColor(.systemPink, for: .normal)
        resetButton.layer.borderWidth = 1
        resetButton.layer.borderColor = UIColor.systemPink.cgColor
        resetButton.layer.cornerRadius = 5
        resetButton.addAction(UIAction { [weak self] _ in
            self?.resetFilters()
        }, for: .touchUpInside)
        
        let applyButton = UIButton(type: .system)
        applyButton.setTitle("გაფილტვრა", for: .normal)
        applyButton.backgroundColor = .systemPink
        applyButton.setTitleColor(.white, for: .normal)
        applyButton.layer.cornerRadius = 5
        applyButton.titleLabel?.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        applyButton.addAction(UIAction { [weak self] _ in
            self?.applyFilters()
        }, for: .touchUpInside)
        
        buttonStack.addArrangedSubview(resetButton)
        buttonStack.addArrangedSubview(applyButton)
        
        stackView.addArrangedSubview(buttonStack)
        
        NSLayoutConstraint.activate([
            resetButton.widthAnchor.constraint(equalTo: applyButton.widthAnchor, multiplier: 0.6),
            applyButton.heightAnchor.constraint(equalToConstant: 50) 
        ])
    }
    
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
            button.backgroundColor = selectedOptions.contains(option) ? .systemBlue : .white
            button.setTitleColor(selectedOptions.contains(option) ? .white : .black, for: .normal)
            button.addAction(UIAction { [weak self] _ in
                var updatedOptions = selectedOptions
                self?.toggleOption(option, selectedOptions: &updatedOptions, button: button)
                updateSelectedOptions(updatedOptions)
            }, for: .touchUpInside)
            buttonStack.addArrangedSubview(button)
        }
        
        stackView.addArrangedSubview(label)
        stackView.addArrangedSubview(buttonStack)
    }
    
    private func toggleOption(_ option: String, selectedOptions: inout Set<String>, button: UIButton) {
        if selectedOptions.contains(option) {
            selectedOptions.remove(option)
            button.backgroundColor = .white
            button.setTitleColor(.black, for: .normal)
        } else {
            selectedOptions.insert(option)
            button.backgroundColor = .systemBlue
            button.setTitleColor(.white, for: .normal)
        }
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





