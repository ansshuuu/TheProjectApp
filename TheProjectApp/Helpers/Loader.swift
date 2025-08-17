//
//  Loader.swift
//  TheProjectApp
//
//  Created by Ashu Sharma on 17/08/25.
//


import UIKit

class Loader {
    
    static let shared = Loader()
    var spinner = UIActivityIndicatorView(style: .large)
    
    private init() { }
    
    func showLoader(on view: UIView) {
        DispatchQueue.main.async {
            self.spinner.color = .gray
            self.spinner.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview(self.spinner)
            
            NSLayoutConstraint.activate([
                self.spinner.centerXAnchor.constraint(equalTo: view.centerXAnchor),
                self.spinner.centerYAnchor.constraint(equalTo: view.centerYAnchor)
            ])
            
            self.spinner.startAnimating()
        }
    }
    
    func hideLoader() {
        DispatchQueue.main.async {
            self.spinner.stopAnimating()
            self.spinner.removeFromSuperview()
        }
    }
}
