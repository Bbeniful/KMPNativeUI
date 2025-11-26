import SwiftUI
import Shared

struct ContentView: View {
    @State private var showContent = false
    @StateObject var viewModel = MainViewModel(repository: PeopleRepository())
    var body: some View {
        VStack {
            List(viewModel.people, id: \.self) { name in
                
                HStack {
                    Image(systemName: "person.circle")
                    VStack(alignment: .leading) {
                        Text(name)
                            .font(.headline)
                        Text("Some other detail")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                }
                
            }
            
            List(viewModel.person, id: \.self) { person in
                
                HStack {
                    Image(systemName: "person.circle")
                    VStack(alignment: .leading) {
                        Text(person.name)
                            .font(.headline)
                        Text("Some other detail")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                }
                
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .padding()
        .task {
            await viewModel.startObserving()
            await viewModel.startObserving2()
            viewModel.testCall()
        }
    }
}

/*struct ContentView_Previews: PreviewProvider {
 static var previews: some View {
 ContentView()
 }
 }*/


class MainViewModel: ObservableObject {
    @Published var people: [String] = []
    @Published var person: [Person] = []
    private let repository: PeopleRepository
    private var watcher: Closeable?
    
    init(repository: PeopleRepository) {
        self.repository = repository
    }
    
    func startObserving() async {
        self.watcher = repository.getPeople().watch { [weak self] list in
            if let swiftList = list as? [String] {
                self?.people = swiftList
            }
        }
    }
    
    func startObserving2() async {
        self.watcher = repository.getPeopleComplex().watch { [weak self] list in
            if let swiftList = list as? [Person] {
                DispatchQueue.main.async {
                    withAnimation {
                        self?.person += swiftList
                    }
                }
            }
        }
    }
    
    func testCall() {
        Task {
            for await item in repository.test() {
                print("Item: \(item)")
            }
        }
    }
    
    deinit {
        watcher?.close()
    }
}
