import SwiftUI

struct OrbitingSpheres: View {
    var body: some View {
        GeometryReader { geometry in
            let size = min(geometry.size.width, geometry.size.height)
            let center = CGPoint(
                x: geometry.size.width / 2,
                y: geometry.size.height / 2
            )
            
            let smallRadius = size / 2 / (1 + 8 / .pi + 2)
            let largeRadius = smallRadius * 2
            let orbitRadius = smallRadius * 8 / .pi
            
            ZStack {
                Circle()
                    .fill(.blue)
                    .frame(width: largeRadius * 2, height: largeRadius * 2)
                    .position(center)
                
                ForEach(0..<8, id: \.self) { index in
                    let angle = CGFloat(index) * .pi / 4 - .pi / 2
                    let x = center.x + orbitRadius * cos(angle)
                    let y = center.y + orbitRadius * sin(angle)
                    
                    Circle()
                        .fill(.red)
                        .frame(width: smallRadius * 2, height: smallRadius * 2)
                        .position(x: x, y: y)
                }
            }
        }
        .border(.green, width: 2)
    }
}

struct HostView: View {
    let topInset: CGFloat
    let bottomInset: CGFloat
    let leadingInset: CGFloat
    let trailingInset: CGFloat
    
    var body: some View {
        OrbitingSpheres()
            .padding(.top, topInset)
            .padding(.bottom, bottomInset)
            .padding(.leading, leadingInset)
            .padding(.trailing, trailingInset)
            .background(.gray.opacity(0.2))
            .border(.blue, width: 3)
    }
}

struct InsetControlsView: View {
    @Binding var topInset: CGFloat
    @Binding var bottomInset: CGFloat
    @Binding var leadingInset: CGFloat
    @Binding var trailingInset: CGFloat
    
    var body: some View {
        VStack(spacing: 20) {
            VStack {
                Text("Top: \(Int(topInset))")
                Slider(value: $topInset, in: 0...200)
            }
            
            VStack {
                Text("Bottom: \(Int(bottomInset))")
                Slider(value: $bottomInset, in: 0...200)
            }
            
            VStack {
                Text("Leading: \(Int(leadingInset))")
                Slider(value: $leadingInset, in: 0...200)
            }
            
            VStack {
                Text("Trailing: \(Int(trailingInset))")
                Slider(value: $trailingInset, in: 0...200)
            }
        }
        .padding()
        .frame(width: 300)
    }
}

struct ContentView: View {
    @State private var topInset: CGFloat = 0
    @State private var bottomInset: CGFloat = 0
    @State private var leadingInset: CGFloat = 0
    @State private var trailingInset: CGFloat = 0
    @State private var showingControls = false
    
    var body: some View {
        ZStack {
            HostView(
                topInset: topInset,
                bottomInset: bottomInset,
                leadingInset: leadingInset,
                trailingInset: trailingInset
            )
            .ignoresSafeArea()
            .border(.red, width: 4)
            
            VStack {
                HStack {
                    Spacer()
                    Button(action: { showingControls.toggle() }) {
                        Image(systemName: "slider.horizontal.3")
                            .font(.title)
                            .padding()
                            .background(.ultraThinMaterial)
                            .clipShape(Circle())
                    }
                    .padding()
                    .popover(isPresented: $showingControls) {
                        InsetControlsView(
                            topInset: $topInset,
                            bottomInset: $bottomInset,
                            leadingInset: $leadingInset,
                            trailingInset: $trailingInset
)
                    }
                }
                Spacer()
            }
        }
    }
}

@main
struct OrbitingSpheresApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}         
