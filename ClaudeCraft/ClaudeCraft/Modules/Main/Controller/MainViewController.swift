import UIKit
import Combine
import SnapKit

final class MainViewController: BaseViewController {
    // MARK: - Properties
    private let viewModel: MainViewModel
    weak var coordinator: MainCoordinator?

    private var cancellables = Set<AnyCancellable>()
    private var items: [String] = []

    // MARK: - Input Subjects

    private let viewDidLoadSubject = PassthroughSubject<Void, Never>()
    private let refreshSubject = PassthroughSubject<Void, Never>()
    private let itemSelectedSubject = PassthroughSubject<Int, Never>()

    // MARK: - UI Components

    private lazy var mainView: MainView = {
        let view = MainView()
        view.onRefresh = { [weak self] in
            self?.refreshSubject.send()
        }
        view.onItemSelected = { [weak self] index in
            self?.itemSelectedSubject.send(index)
        }
        return view
    }()

    // MARK: - Initialization

    init(viewModel: MainViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        viewDidLoadSubject.send()
    }

    // MARK: - Setup

    override func setupUI() {
        super.setupUI()

        navigationItem.title = "ClaudeCraft"
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            image: UIImage(systemName: "plus"),
            style: .plain,
            target: self,
            action: #selector(addButtonTapped)
        )
        view.addSubview(mainView)
        navigationItem.leftBarButtonItem = UIBarButtonItem(
            image: UIImage(named: "back"),
            style: .plain,
            target: nil,
            action: nil)
        
                
        var config: UIButton.Configuration
        if #available(iOS 26.0, *) {
            config = UIButton.Configuration.glass()
        } else {
            config = UIButton.Configuration.plain()
        }
        config.image = UIImage(systemName: "square.and.arrow.up")
        config.title = "ConfigButton"
        config.baseForegroundColor = .black
     
        let button = UIButton(configuration: config)
        button.backgroundColor = .systemPink
        view.addSubview(button)
        button.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(mainView.snp.bottom).offset(20)
        }
        
    }

    override func setupConstraints() {
        super.setupConstraints()
        mainView.snp.makeConstraints { make in
            make.leading.top.trailing.equalToSuperview()
            make.bottom.equalToSuperview().dividedBy(2)
        }
    }

    // MARK: - Bind ViewModel

    override func bindViewModel() {
        super.bindViewModel()

        let input = MainViewModel.Input(
            viewDidLoad: viewDidLoadSubject.eraseToAnyPublisher(),
            refresh: refreshSubject.eraseToAnyPublisher(),
            itemSelected: itemSelectedSubject.eraseToAnyPublisher()
        )

        let output = viewModel.transform(input: input)

        // Bind title
        output.title
            .receive(on: DispatchQueue.main)
            .sink { [weak self] title in
                self?.title = title
            }
            .store(in: &cancellables)

        // Bind items
        output.items
            .receive(on: DispatchQueue.main)
            .sink { [weak self] items in
                self?.items = items
                self?.mainView.reloadData(items)
            }
            .store(in: &cancellables)

        // Bind loading
        output.isLoading
            .receive(on: DispatchQueue.main)
            .sink { [weak self] isLoading in
                if isLoading {
                    self?.showLoading()
                } else {
                    self?.hideLoading()
                }
            }
            .store(in: &cancellables)

        // Bind error
        output.error
            .receive(on: DispatchQueue.main)
            .sink { [weak self] error in
                self?.showToast(error)
            }
            .store(in: &cancellables)
    }

    // MARK: - Actions

    @objc private func addButtonTapped() {
        coordinator?.presentModal()
    }
}
