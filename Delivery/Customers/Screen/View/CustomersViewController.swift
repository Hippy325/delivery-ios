//
//  CustomersViewController.swift
//  Delivery
//
//  Created by Tigran Garibyan on 22.12.2026.
//

import UIKit

final class CustomersViewController: UIViewController {

    // MARK: - View

    private let appBar = CustomersAppBarView()

    private lazy var filterTextField: BaseTextField = {
        let textField = BaseTextField(returnKeyType: .search)
        textField.icon = .searchIcon
        textField.placeholder = "Имя, телефон или адрес"
        textField.autocapitalizationType = .none
        textField.clearButtonMode = .whileEditing
        return textField
    }()

    private let allFilterItem = ItemView(title: CustomersFilter.all.title)
    private let regularFilterItem = ItemView(title: CustomersFilter.regular.title)
    private let noAddressFilterItem = ItemView(title: CustomersFilter.noAddress.title)

    private lazy var filtersStackView: UIStackView = {
        let stackView = UIStackView(
            arrangedSubviews: [
                allFilterItem,
                regularFilterItem,
                noAddressFilterItem,
                UIView()
            ]
        )
        stackView.axis = .horizontal
        stackView.alignment = .center
        stackView.spacing = 8
        return stackView
    }()

    private let shownLabel: UILabel = {
        let label = UILabel()
        label.font = .font(11, weight: .medium)
        label.textColor = .faint
        label.text = "Показано 0 из 0"
        return label
    }()

    private let sortLabel: UILabel = {
        let label = UILabel()
        label.font = .font(11, weight: .regular)
        label.textColor = .faint
        label.text = "Сортировка: по сумме"
        label.textAlignment = .right
        label.setContentCompressionResistancePriority(.required, for: .horizontal)
        return label
    }()

    private lazy var infoStackView: UIStackView = {
        let stackView = UIStackView(
            arrangedSubviews: [shownLabel, UIView(), sortLabel]
        )
        stackView.axis = .horizontal
        stackView.alignment = .center
        stackView.spacing = 8
        return stackView
    }()

    private lazy var customersTableView: UITableView = {
        let tableView = UITableView(frame: .zero, style: .plain)
        tableView.backgroundColor = .clear
        tableView.separatorStyle = .none
        tableView.showsVerticalScrollIndicator = false
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 90
        tableView.contentInsetAdjustmentBehavior = .never
        return tableView
    }()

    // MARK: - Private properties

    private static let customerCellIdentifier = "CustomerCell"

    private let presenter: ICustomersPresenter
    private var customers: [CustomerItem] = []
    private var currentSortType: CustomersSortType = .totalAmount

    // MARK: - Init

    init(presenter: ICustomersPresenter) {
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
        hideKeyboardWhenTappedAround()
        setupUI()
        presenter.loadData()
    }

    // MARK: - Private methods

    private func setupUI() {
        view.backgroundColor = .background

        customersTableView.dataSource = self
        customersTableView.delegate = self
        customersTableView.register(
            CustomerCell.self,
            forCellReuseIdentifier: Self.customerCellIdentifier
        )

        filterTextField.onTextChanged = { [weak self] text in
            self?.presenter.updateSearchQuery(text)
        }

        allFilterItem.addTarget(
            self,
            action: #selector(didTapFilter(_:)),
            for: .touchUpInside
        )
        regularFilterItem.addTarget(
            self,
            action: #selector(didTapFilter(_:)),
            for: .touchUpInside
        )
        noAddressFilterItem.addTarget(
            self,
            action: #selector(didTapFilter(_:)),
            for: .touchUpInside
        )
        allFilterItem.isSelected = true

        appBar.sortButton.showsMenuAsPrimaryAction = true
        appBar.sortButton.menu = makeSortMenu()

        view.addSubview(appBar)
        view.addSubview(filterTextField)
        view.addSubview(filtersStackView)
        view.addSubview(infoStackView)
        view.addSubview(customersTableView)

        appBar.translatesAutoresizingMaskIntoConstraints = false
        filterTextField.translatesAutoresizingMaskIntoConstraints = false
        filtersStackView.translatesAutoresizingMaskIntoConstraints = false
        infoStackView.translatesAutoresizingMaskIntoConstraints = false
        customersTableView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            appBar.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            appBar.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            appBar.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            filterTextField.topAnchor.constraint(equalTo: appBar.bottomAnchor, constant: 16),
            filterTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            filterTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            filtersStackView.topAnchor.constraint(
                equalTo: filterTextField.bottomAnchor,
                constant: 16
            ),
            filtersStackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            filtersStackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            infoStackView.topAnchor.constraint(
                equalTo: filtersStackView.bottomAnchor,
                constant: 12
            ),
            infoStackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            infoStackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            customersTableView.topAnchor.constraint(
                equalTo: infoStackView.bottomAnchor,
                constant: 10
            ),
            customersTableView.leadingAnchor.constraint(
                equalTo: view.leadingAnchor,
                constant: 20
            ),
            customersTableView.trailingAnchor.constraint(
                equalTo: view.trailingAnchor,
                constant: -20
            ),
            customersTableView.bottomAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.bottomAnchor
            )
        ])
    }

    @objc private func didTapFilter(_ sender: ItemView) {
        if sender === allFilterItem {
            presenter.updateFilter(.all)
        } else if sender === regularFilterItem {
            presenter.updateFilter(.regular)
        } else if sender === noAddressFilterItem {
            presenter.updateFilter(.noAddress)
        }
    }

    private func makeSortMenu() -> UIMenu {
        let actions = CustomersSortType.allCases.map { sortType in
            UIAction(
                title: sortType.title,
                state: sortType == currentSortType ? .on : .off
            ) { [weak self] _ in
                self?.presenter.updateSortType(sortType)
            }
        }

        return UIMenu(title: "Сортировка", children: actions)
    }
}

// MARK: - Extension ICustomersView

extension CustomersViewController: ICustomersView {

    func updateTable(_ customers: [CustomerItem]) {
        self.customers = customers
        customersTableView.reloadData()
    }

    func updateHeader(
        totalCount: Int,
        addressesCount: Int,
        shownCount: Int
    ) {
        appBar.configure(totalCount: totalCount, addressesCount: addressesCount)
        shownLabel.text = "Показано \(shownCount) из \(totalCount)"
    }

    func updateSortType(_ sortType: CustomersSortType) {
        currentSortType = sortType
        sortLabel.text = "Сортировка: \(sortType.shortTitle)"
        appBar.sortButton.menu = makeSortMenu()
    }

    func updateFilter(_ filter: CustomersFilter) {
        allFilterItem.isSelected = filter == .all
        regularFilterItem.isSelected = filter == .regular
        noAddressFilterItem.isSelected = filter == .noAddress
    }

    func showLoading() {
        showLoadingIndicator()
    }

    func hideLoading() {
        hideLoadingIndicator()
    }
}

// MARK: - Extension UITableViewDataSource

extension CustomersViewController: UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        customers.count
    }

    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: Self.customerCellIdentifier,
            for: indexPath
        ) as? CustomerCell else {
            return UITableViewCell()
        }

        cell.configure(customers[indexPath.row])
        return cell
    }
}

// MARK: - Extension UITableViewDelegate

extension CustomersViewController: UITableViewDelegate {

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)

        guard customers.indices.contains(indexPath.row) else { return }
        presenter.didSelectCustomer(customers[indexPath.row])
    }
}
