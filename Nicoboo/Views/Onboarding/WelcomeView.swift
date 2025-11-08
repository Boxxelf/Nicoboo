import SwiftUI

struct WelcomeView: View {
    let onNext: () -> Void

    var body: some View {
        VStack(spacing: AppSpacing.large) {
            Spacer()

            Image("welcome_bear_thumbsup")
                .resizable()
                .scaledToFit()
                .frame(height: 220)
                .accessibilityHidden(true)

            VStack(spacing: AppSpacing.medium) {
                Text("Congratulations!!")
                    .font(AppTypography.handwritten)
                    .multilineTextAlignment(.center)

                Text("You decided to quit smoking. This is the best decision you have ever made.")
                    .font(AppTypography.body)
                    .foregroundStyle(AppColors.primaryText)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, AppSpacing.xLarge)

                Text("You can do this!!")
                    .font(AppTypography.title2)
                    .foregroundStyle(AppColors.accentOrange)
            }

            Spacer()

            HandDrawnButton(backgroundColor: AppColors.accentYellow) {
                onNext()
            } label: {
                Text("Let's go")
            }
            .padding(.horizontal, AppSpacing.large)

            Spacer().frame(height: AppSpacing.large)
        }
    }
}

#Preview {
    WelcomeView {}.background(AppColors.background)
}
