import UIKit
import SnapKit

final class CartView: BaseView {
    // MARK: - UI Components

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .themeHeadline
        label.textColor = .themeTextPrimary
        label.text = "Shopping Cart"
        return label
    }()

    private let tableView: UITableView = {
        let tableView = UITableView(frame: .zero, style: .plain)
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "CartCell")
        tableView.separatorStyle = .singleLine
        tableView.rowHeight = 60
        return tableView
    }()

    private let totalLabel: UILabel = {
        let label = UILabel()
        label.font = .themeTitle2
        label.textColor = .themeTextPrimary
        label.textAlignment = .right
        return label
    }()

    private let checkoutButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Checkout", for: .normal)
        button.titleLabel?.font = .themeHeadline
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .themePrimary
        button.layer.cornerRadius = 8
        return button
    }()

    // MARK: - Properties

    private var items: [String] = []
    private var total: Double = 0

    var onCheckout: (() -> Void)?
    var onItemSelected: ((Int) -> Void)?

    // MARK: - Setup

    override func setupUI() {
        super.setupUI()
        backgroundColor = .themeBackground

        addSubview(titleLabel)
        addSubview(tableView)
        addSubview(totalLabel)
        addSubview(checkoutButton)

        tableView.delegate = self
        tableView.dataSource = self

        checkoutButton.addTarget(self, action: #selector(checkoutTapped), for: .touchUpInside)
    }

    override func setupConstraints() {
        super.setupConstraints()

        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(safeAreaLayoutGuide).offset(16)
            make.leading.equalToSuperview().offset(16)
        }

        tableView.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(16)
            make.leading.trailing.equalToSuperview()
            make.bottom.equalTo(totalLabel.snp.top).offset(-16)
        }

        totalLabel.snp.makeConstraints { make in
            make.leading.equalToSuperview().offset(16)
            make.trailing.equalToSuperview().offset(-16)
            make.bottom.equalTo(checkoutButton.snp.top).offset(-16)
        }

        checkoutButton.snp.makeConstraints { make in
            make.leading.equalToSuperview().offset(16)
            make.trailing.equalToSuperview().offset(-16)
            make.bottom.equalTo(safeAreaLayoutGuide).offset(-16)
            make.height.equalTo(50)
        }
    }

    // MARK: - Actions

    @objc private func checkoutTapped() {
        onCheckout?()
    }

    // MARK: - Public Methods

    func reloadData(_ items: [String], total: Double) {
        self.items = items
        self.total = total
        totalLabel.text = "Total: $\(String(format: "%.2f", total))"
        tableView.reloadData()
    }
}

// MARK: - UITableViewDataSource

extension CartView: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return items.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "CartCell", for: indexPath)
        cell.textLabel?.text = items[indexPath.row]
        cell.textLabel?.textColor = .themeTextPrimary
        return cell
    }
}

// MARK: - UITableViewDelegate

extension CartView: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        onItemSelected?(indexPath.row)
    }
}
