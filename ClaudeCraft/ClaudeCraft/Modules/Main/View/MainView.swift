import UIKit
import SnapKit

final class MainView: BaseView {
    // MARK: - UI Components

    private let tableView: UITableView = {
        let tableView = UITableView(frame: .zero, style: .plain)
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "Cell")
        tableView.separatorStyle = .singleLine
        tableView.rowHeight = 56
        return tableView
    }()

    private let refreshControl = UIRefreshControl()

    // MARK: - Properties

    private var items: [String] = []

    var onRefresh: (() -> Void)?
    var onItemSelected: ((Int) -> Void)?

    // MARK: - Setup

    override func setupUI() {
        super.setupUI()

        addSubview(tableView)
        tableView.refreshControl = refreshControl

        refreshControl.addTarget(self, action: #selector(handleRefresh), for: .valueChanged)
        tableView.delegate = self
        tableView.dataSource = self
    }

    override func setupConstraints() {
        super.setupConstraints()

        tableView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
    }

    // MARK: - Actions

    @objc private func handleRefresh() {
        onRefresh?()
    }

    // MARK: - Public Methods

    func reloadData(_ items: [String]) {
        self.items = items
        tableView.reloadData()
        refreshControl.endRefreshing()
    }

    func endRefreshing() {
        refreshControl.endRefreshing()
    }
}

// MARK: - UITableViewDataSource

extension MainView: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return items.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath)
        cell.textLabel?.text = items[indexPath.row]
        return cell
    }
}

// MARK: - UITableViewDelegate

extension MainView: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        onItemSelected?(indexPath.row)
    }
}
