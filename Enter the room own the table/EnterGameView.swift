import Foundation
import SwiftUI

struct EnterEntryScreen: View {
    @StateObject private var loader: EnterWebLoader

    init(loader: EnterWebLoader) {
        _loader = StateObject(wrappedValue: loader)
    }

    var body: some View {
        ZStack {
            EnterWebViewBox(loader: loader)
                .opacity(loader.state == .finished ? 1 : 0.5)
            switch loader.state {
            case .progressing(let percent):
                EnterProgressIndicator(value: percent)
            case .failure(let err):
                EnterErrorIndicator(err: err)  // err теперь String
            case .noConnection:
                EnterOfflineIndicator()
            default:
                EmptyView()
            }
        }
    }
}

private struct EnterProgressIndicator: View {
    let value: Double
    var body: some View {
        GeometryReader { geo in
            EnterLoadingOverlay(progress: value)
                .frame(width: geo.size.width, height: geo.size.height)
                .background(Color.black)
        }
    }
}

private struct EnterErrorIndicator: View {
    let err: String  // было Error, стало String
    var body: some View {
        Text("Error: \(err)").foregroundColor(.red)
    }
}

private struct EnterOfflineIndicator: View {
    var body: some View {
        Text("No internet connection").foregroundColor(.gray)
    }
}
