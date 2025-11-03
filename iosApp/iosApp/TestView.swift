import SwiftUI
import PhotosUI
import ComposeApp

class IOSNativeViewFactory: NativeViewFactory {
    static var shared = IOSNativeViewFactory()

    func createMediaPicker(
        onPicked: @escaping (String) -> Void
    ) -> UIViewController {
        return UIHostingController(rootView: TestView())
    }

    func testView() -> UIViewController {
        return UIHostingController(rootView: TestView())
    }

}

struct TestView: View {
    @StateObject private var viewModel = ContentViewModel()

    var body: some View {
        Button(action: { print("Click") }) {
            Text("Test view").font(.headline)
        }
        PhotosPicker(
            selection: $viewModel.selection,
            selectionBehavior: .continuousAndOrdered,
            matching: .images,
            preferredItemEncoding: .current,
            photoLibrary: .shared()
        ) {
            Text("Select Photos")
        }
        .photosPickerStyle(.inline)
        .photosPickerDisabledCapabilities(.selectionActions)
        .photosPickerAccessoryVisibility(.hidden, edges: .all)
        .ignoresSafeArea()
    }
}
