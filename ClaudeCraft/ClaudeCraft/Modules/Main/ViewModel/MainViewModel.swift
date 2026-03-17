import Foundation
import Combine

final class MainViewModel: ViewModelType {
    // MARK: - Input

    struct Input {
        let viewDidLoad: AnyPublisher<Void, Never>
        let refresh: AnyPublisher<Void, Never>
        let itemSelected: AnyPublisher<Int, Never>
    }

    // MARK: - Output

    struct Output {
        let title: AnyPublisher<String, Never>
        let items: AnyPublisher<[String], Never>
        let isLoading: AnyPublisher<Bool, Never>
        let error: AnyPublisher<String, Never>
    }

    // MARK: - Properties

    private var cancellables = Set<AnyCancellable>()

    // MARK: - Transform

    func transform(input: Input) -> Output {
        let title = Just("ClaudeCraft")
            .eraseToAnyPublisher()

        let isLoading = PassthroughSubject<Bool, Never>()
        let error = PassthroughSubject<String, Never>()

        let items = PassthroughSubject<[String], Never>()

        // Handle viewDidLoad
        input.viewDidLoad
            .merge(with: input.refresh)
            .handleEvents(receiveOutput: { _ in isLoading.send(true) })
            .sink { [weak self] _ in
                self?.fetchData(isLoading: isLoading, items: items, error: error)
            }
            .store(in: &cancellables)

        // Handle item selection
        input.itemSelected
            .sink { index in
                print("Selected item at index: \(index)")
            }
            .store(in: &cancellables)

        return Output(
            title: title,
            items: items.eraseToAnyPublisher(),
            isLoading: isLoading.eraseToAnyPublisher(),
            error: error.eraseToAnyPublisher()
        )
    }

    // MARK: - Private Methods

    private func fetchData(
        isLoading: PassthroughSubject<Bool, Never>,
        items: PassthroughSubject<[String], Never>,
        error: PassthroughSubject<String, Never>
    ) {
        // Simulate network request
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            isLoading.send(false)
            items.send(["Item 1", "Item 2", "Item 3", "Item 4", "Item 5"])
        }
    }
}
