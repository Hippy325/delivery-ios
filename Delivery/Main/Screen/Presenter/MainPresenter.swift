//
//  MainPresenter.swift
//  Delivery
//
//  Created by Tigran Garibyan on 08.12.2026.
//

import Foundation

final class MainPresenter: IMainPresenter {

    // MARK: - Public properties

    weak var view: IMainView?

    // MARK: - Private properties

    private let service: IMainService
    private let router: IMainRouter
    private let appStored: IAppStored
    private var cancelable: (any Cancellable)?
    private var model: MainScreenModel? {
        didSet {
            updateUI()
        }
    }

    // MARK: - Init

    init(
        service: IMainService,
        router: IMainRouter,
        appStored: IAppStored
    ) {
        self.service = service
        self.router = router
        self.appStored = appStored
    }

    deinit {
        cancelable?.cancel()
    }

    // MARK: - Public methods

    func loadData() {
        view?.showGreeting(appStored.getNickname() ?? "")
        view?.showLoading()

        cancelable?.cancel()
        cancelable = service.getTodayOrders { [weak self] result in
            guard let self else { return }

            cancelable = nil
            view?.hideLoading()

            switch result {
            case .success(let dto):
                model = MainScreenModel.make(from: dto)

            case .failure(let error):
                view?.showError(error: error)
            }
        }
    }

    func didTapNewOrder() {
        router.showNewOrder()
    }

    func didTapRegularClients() {
        router.showRegularClients()
    }

    func didTapAllOrders() {
        router.showAllOrders()
    }

    func didSelectOrder(_ order: MainOrder) {
        router.showOrderDetails(order)
    }

    // MARK: - Private methods

    private func updateUI() {
        guard let model else { return }

        view?.showSummary(model.summary)
        view?.showRegularClients(count: model.regularClientsCount)
        view?.showOrders(model.orders)
    }
}
