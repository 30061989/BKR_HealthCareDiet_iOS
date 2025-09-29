//
//  AsyncCachedImageView.swift
//  HealthCareDiet
//
//  Created by BrycenVN on 3/8/25.
//

import SwiftUI
import Kingfisher

struct CachedImageView: View {
    let url: URL?
    var placeholder: AnyView = AnyView(ProgressView())
    var errorView: AnyView = AnyView(Image(systemName: "photo").resizable().foregroundColor(.gray))
    var contentMode: SwiftUI.ContentMode = .fill
    var cornerRadius: CGFloat = 0
    var width: CGFloat?
    var height: CGFloat?

    @State private var loadFailed = false

    var body: some View {
        if loadFailed {
            errorView
                .frame(width: width, height: height)
                .clipped()
                .cornerRadius(cornerRadius)
        } else {
            KFImage(url)
                .onFailure { _ in
                    loadFailed = true
                }
                .placeholder {
                    placeholder
                }
                .cancelOnDisappear(true)
                .resizable()
                .aspectRatio(contentMode: contentMode)
                .frame(width: width, height: height)
                .clipped()
                .cornerRadius(cornerRadius)
        }
    }
}
