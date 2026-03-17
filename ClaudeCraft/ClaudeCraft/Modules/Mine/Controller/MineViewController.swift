import UIKit
import Combine
import SnapKit

final class MineViewController: BaseViewController {
    // MARK: - Properties

    private let viewModel = MineViewModel()
    weak var coordinator: MineCoordinator?

    private var cancellables = Set<AnyCancellable>()

    // MARK: - Input Subjects

    private let viewDidLoadSubject = PassthroughSubject<Void, Never>()

    // MARK: - UI Components

    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 24, weight: .bold)
        label.textColor = .themeTextPrimary
        label.textAlignment = .center
        return label
    }()

    private lazy var descriptionLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16)
        label.textColor = .themeTextSecondary
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        viewDidLoadSubject.send()
    }

    // MARK: - Setup

    override func setupUI() {
        super.setupUI()
        navigationItem.title = "我的"
        view.addSubview(titleLabel)
        view.addSubview(descriptionLabel)
    }

    override func setupConstraints() {
        super.setupConstraints()
        titleLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.centerY.equalToSuperview().offset(-30)
        }
        descriptionLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(titleLabel.snp.bottom).offset(16)
            make.leading.trailing.equalToSuperview().inset(32)
        }
    }

    // MARK: - Bind ViewModel

    override func bindViewModel() {
        super.bindViewModel()

        let input = MineViewModel.Input(
            viewDidLoad: viewDidLoadSubject.eraseToAnyPublisher()
        )

        let output = viewModel.transform(input: input)

        // Bind title
        output.title
            .receive(on: DispatchQueue.main)
            .sink { [weak self] title in
                self?.titleLabel.text = title
            }
            .store(in: &cancellables)

        // Bind description
        output.description
            .receive(on: DispatchQueue.main)
            .sink { [weak self] description in
                self?.descriptionLabel.text = description
            }
            .store(in: &cancellables)
    }
}
