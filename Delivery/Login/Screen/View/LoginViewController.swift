//
//  LoginViewController.swift
//  Delivery
//
//  Created by Tigran Garibyan on 28.11.2026.
//

import UIKit

final class LoginViewController: UIViewController {

    // MARK: - View

    private let appBar = LoginAppBarView()
    private let loginContainer = LoginContainerView()

    private lazy var loadingOverlay: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor.black.withAlphaComponent(0.35)
        view.isHidden = true
        view.accessibilityViewIsModal = true
        return view
    }()

    private lazy var activityIndicator: UIActivityIndicatorView = {
        let indicator = UIActivityIndicatorView(style: .large)
        indicator.color = .white
        indicator.hidesWhenStopped = true
        return indicator
    }()

    // MARK: - Private properties

    private let presenter: ILoginPresenter

    // MARK: - Init

    init(presenter: ILoginPresenter) {
        self.presenter = presenter
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        hideKeyboardWhenTappedAround()
        setupUI()
    }

    // MARK: - Private methods

    private func setupUI() {
        view.backgroundColor = .background
        view.addSubview(appBar)
        view.addSubview(loginContainer)

        loginContainer.delegate = self

        NSLayoutConstraint.activate([
            appBar.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor,
                constant: 11
            ),
            appBar.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            appBar.trailingAnchor.constraint(equalTo: view.trailingAnchor),

            loginContainer.topAnchor.constraint(equalTo: appBar.bottomAnchor, constant: 20),
            loginContainer.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            loginContainer.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
        ])

        setupLoadingView()
    }

    private func setupLoadingView() {
        view.addSubview(loadingOverlay)
        loadingOverlay.addSubview(activityIndicator)

        loadingOverlay.translatesAutoresizingMaskIntoConstraints = false
        activityIndicator.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            loadingOverlay.topAnchor.constraint(equalTo: view.topAnchor),
            loadingOverlay.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            loadingOverlay.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            loadingOverlay.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            activityIndicator.centerXAnchor.constraint(equalTo: loadingOverlay.centerXAnchor),
            activityIndicator.centerYAnchor.constraint(equalTo: loadingOverlay.centerYAnchor),
        ])
    }
}

// MARK: - Extension LoginContainerDelegate

extension LoginViewController: LoginContainerDelegate {

    func loginContainerDidTapContinue() {
        presenter.login()
    }

    func loginContinerNicknameDidChange(_ value: String) {
        presenter.updateNickname(value)
    }
}

// MARK: - Extension ILoginView

extension LoginViewController: ILoginView {

    func textFieldError(_ error: String?) {
        loginContainer.showError(error)
    }

    func showLoading() {
        view.endEditing(true)
        view.bringSubviewToFront(loadingOverlay)
        loadingOverlay.isHidden = false
        loadingOverlay.accessibilityViewIsModal = true
        activityIndicator.startAnimating()
    }

    func hideLoading() {
        activityIndicator.stopAnimating()
        loadingOverlay.isHidden = true
        loadingOverlay.accessibilityViewIsModal = false
    }
}
