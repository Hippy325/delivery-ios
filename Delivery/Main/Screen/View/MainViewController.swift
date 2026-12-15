//
//  MainViewController.swift
//  Delivery
//
//  Created by Tigran Garibyan on 08.12.2026.
//

import UIKit

final class MainViewController: UIViewController {

    // MARK: - View

    private let appBar = MainAppBarView()
    private let infoView = MainInfoView()

    private let newOrderButton: CustomButton = {
        let button = CustomButton(buttonStyle: .primary, buttonSize: .normal)
        button.title = "Новый заказ"
        button.image = .plusIcon.withTintColor(.white)
        return button
    }()

    private let regularClientsView = MainRegularClientsView()
    private let ordersHeaderView = MainOrdersHeaderView()
    private let emptyOrdersView = MainEmptyOrdersView()

    private lazy var ordersTableView: UITableView = {
        let tableView = UITableView(frame: .zero, style: .plain)
        tableView.backgroundColor = .clear
        tableView.separatorStyle = .none
        tableView.showsVerticalScrollIndicator = false
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 110
        tableView.contentInsetAdjustmentBehavior = .never
        return tableView
    }()

    private lazy var mainStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.addArrangedSubview(appBar)
        stackView.setCustomSpacing(16, after: appBar)
        stackView.addArrangedSubview(infoView)
        stackView.setCustomSpacing(14, after: infoView)
        stackView.addArrangedSubview(newOrderButton)
        stackView.setCustomSpacing(14, after: newOrderButton)
        stackView.addArrangedSubview(regularClientsView)
        stackView.setCustomSpacing(12, after: regularClientsView)
        stackView.addArrangedSubview(ordersHeaderView)
        return stackView
    }()

    // MARK: - Private properties

    private static let orderCellIdentifier = "MainOrderCell"

    private let presenter: IMainPresenter
    private var orders: [MainOrder] = []

    // MARK: - Init

    init(presenter: IMainPresenter) {
        self.presenter = presenter
        super.init(nibName: nil, bundle: nil)
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        presenter.loadData()
    }

    // MARK: - Private methods

    private func setupUI() {
        view.backgroundColor = .background

        ordersTableView.dataSource = self
        ordersTableView.delegate = self
        ordersTableView.register(
            MainOrderCell.self,
            forCellReuseIdentifier: Self.orderCellIdentifier
        )

        newOrderButton.addTarget(
            self,
            action: #selector(didTapNewOrder),
            for: .touchUpInside
        )
        ordersHeaderView.allButton.addTarget(
            self,
            action: #selector(didTapAllOrders),
            for: .touchUpInside
        )

        regularClientsView.isUserInteractionEnabled = true
        regularClientsView.addGestureRecognizer(
            UITapGestureRecognizer(
                target: self,
                action: #selector(didTapRegularClients)
            )
        )

        view.addSubview(mainStackView)
        view.addSubview(ordersTableView)
        view.addSubview(emptyOrdersView)

        mainStackView.translatesAutoresizingMaskIntoConstraints = false
        ordersTableView.translatesAutoresizingMaskIntoConstraints = false
        emptyOrdersView.translatesAutoresizingMaskIntoConstraints = false

        emptyOrdersView.isHidden = true

        NSLayoutConstraint.activate([
            mainStackView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            mainStackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            mainStackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            ordersTableView.topAnchor.constraint(equalTo: mainStackView.bottomAnchor, constant: 10),
            ordersTableView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            ordersTableView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            ordersTableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),

            emptyOrdersView.topAnchor.constraint(equalTo: mainStackView.bottomAnchor, constant: 10),
            emptyOrdersView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            emptyOrdersView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
        ])
    }

    @objc private func didTapNewOrder() {
        presenter.didTapNewOrder()
    }

    @objc private func didTapRegularClients() {
        presenter.didTapRegularClients()
    }

    @objc private func didTapAllOrders() {
        presenter.didTapAllOrders()
    }
}

// MARK: - Extension IMainView

extension MainViewController: IMainView {

    func showGreeting(_ name: String) {
        appBar.configure(name)
    }

    func showSummary(_ summary: MainSummary) {
        infoView.configure(
            ordersCount: summary.ordersCount,
            totalAmount: summary.totalAmount,
            clientsCount: summary.clientsCount,
            canceledCount: summary.canceledCount,
            averageCheck: summary.averageCheck
        )
    }

    func showRegularClients(count: Int) {
        regularClientsView.configure(clientsCount: count)
    }

    func showOrders(_ orders: [MainOrder]) {
        self.orders = orders
        ordersTableView.isHidden = orders.isEmpty
        emptyOrdersView.isHidden = !orders.isEmpty
        ordersTableView.reloadData()
    }

    func showLoading() {
        showLoadingIndicator()
    }

    func hideLoading() {
        hideLoadingIndicator()
    }
}

// MARK: - Extension UITableViewDataSource

extension MainViewController: UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        orders.count
    }

    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: Self.orderCellIdentifier,
            for: indexPath
        ) as? MainOrderCell else {
            return UITableViewCell()
        }

        cell.configure(orders[indexPath.row])
        return cell
    }
}

// MARK: - Extension UITableViewDelegate

extension MainViewController: UITableViewDelegate {

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)

        guard orders.indices.contains(indexPath.row) else { return }
        presenter.didSelectOrder(orders[indexPath.row])
    }
}
