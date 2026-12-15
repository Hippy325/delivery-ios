//
//  MainAppBarView.swift
//  Delivery
//
//  Created by Tigran Garibyan on 08.12.2026.
//

import UIKit

final class MainAppBarView: UIView {
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.font = .font(26, weight: .demibold)
        label.textColor = .ink
        return label
    }()
    private lazy var dateLabel: UILabel = {
        let label = UILabel()
        label.font = .font(13, weight: .regular)
        label.textColor = .muted
        return label
    }()
    private lazy var iconBackgroundView: UIView = {
        let view = UIView()
        view.backgroundColor = .primarySoft
        return view
    }()
    private lazy var iconLabel: UILabel = {
        let label = UILabel()
        label.font = .font(16, weight: .demibold)
        label.textColor = .primaryDark
        return label
    }()
    
    init() {
        super.init(frame: .zero)
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        iconBackgroundView.layer.cornerRadius = iconBackgroundView.frame.height / 2
    }
    
    private func setupUI() {
        addSubview(titleLabel)
        addSubview(dateLabel)
        addSubview(iconBackgroundView)
        iconBackgroundView.addSubview(iconLabel)
        
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        dateLabel.translatesAutoresizingMaskIntoConstraints = false
        iconBackgroundView.translatesAutoresizingMaskIntoConstraints = false
        iconLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: topAnchor, constant: 8),
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor),
            dateLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 6),
            dateLabel.leadingAnchor.constraint(equalTo: leadingAnchor),
            dateLabel.bottomAnchor.constraint(equalTo: bottomAnchor),
            iconBackgroundView.centerYAnchor.constraint(equalTo: centerYAnchor),
            iconBackgroundView.trailingAnchor.constraint(equalTo: trailingAnchor),
            iconBackgroundView.heightAnchor.constraint(equalToConstant: 44),
            iconBackgroundView.widthAnchor.constraint(equalToConstant: 44),
            iconLabel.centerYAnchor.constraint(equalTo: iconBackgroundView.centerYAnchor),
            iconLabel.centerXAnchor.constraint(equalTo: iconBackgroundView.centerXAnchor),
        ])
    }
    
    func configure(_ name: String) {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd MMMM"
        formatter.locale = Locale(identifier: "ru_RU")
        dateLabel.text = "Сегодня, \(formatter.string(from: .now))"
        titleLabel.text = "Привет, \(name)"
        iconLabel.text = name.uppercased().first.map { String($0) }
    }
}
