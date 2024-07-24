//
//  UIBarButtonItem.swift
//  FlowerCatalogAPP
//
//  Created by Nini Bardavelidze on 23.07.24.
//

import UIKit
import Combine

final class CombineButton: UIButton {
    private var tapSubject = PassthroughSubject<Void, Never>()
    
    var tapPublisher: AnyPublisher<Void, Never> {
        return tapSubject.eraseToAnyPublisher()
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup()
    }
    
    private func setup() {
        addAction(UIAction { [weak self] _ in
            self?.tapSubject.send(())
        }, for: .touchUpInside)
    }
}

