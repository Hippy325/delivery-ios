//
//  LoadingOverlayView.swift
//  Delivery
//
//  Created by Tigran Garibyan on 14.12.2026.
//

import UIKit

final class LoadingOverlayView: UIView {

    // MARK: - View

    private let activityIndicator: UIActivityIndicatorView = {
        let indicator = UIActivityIndicatorView(style: .large)
        indicator.color = .white
        indicator.hidesWhenStopped = true
        return indicator
    }()

    // MARK: - Init

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Public methods

    func startAnimating() {
        superview?.bringSubviewToFront(self)
        isHidden = false
        accessibilityViewIsModal = true
        activityIndicator.startAnimating()
    }

    func stopAnimating() {
        activityIndicator.stopAnimating()
        isHidden = true
        accessibilityViewIsModal = false
    }

    // MARK: - Private methods

    private func setupUI() {
        backgroundColor = UIColor.black.withAlphaComponent(0.35)
        isHidden = true
        accessibilityViewIsModal = true

        addSubview(activityIndicator)
        activityIndicator.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            activityIndicator.centerXAnchor.constraint(equalTo: centerXAnchor),
            activityIndicator.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
    }
}
