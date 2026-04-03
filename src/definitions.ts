export interface BannerViewOptions {
  /** X position in CSS pixels from the left edge of the screen */
  x: number;
  /** Y position in CSS pixels from the top edge of the screen */
  y: number;
  /** Width in CSS pixels */
  width: number;
  /** Height in CSS pixels */
  height: number;
  /**
   * Which native view implementation to use.
   * Android: 'android-view' (default) | 'compose'
   * iOS:     'uikit' (default) | 'swiftui'
   */
  viewType?: 'android-view' | 'compose' | 'uikit' | 'swiftui';
}

export interface YandexAdsPlugin {
  echo(options: { value: string }): Promise<{ value: string }>;
  /**
   * Show a native placeholder banner view at the given screen position.
   * On Android you can choose between a traditional View or Jetpack Compose.
   * On iOS you can choose between UIKit or SwiftUI.
   */
  showBannerView(options: BannerViewOptions): Promise<void>;
  /** Remove the native banner view from the screen. */
  hideBannerView(): Promise<void>;
}
