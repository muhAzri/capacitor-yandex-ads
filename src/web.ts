import { WebPlugin } from '@capacitor/core';

import type { BannerViewOptions, YandexAdsPlugin } from './definitions';

export class YandexAdsWeb extends WebPlugin implements YandexAdsPlugin {
  async echo(options: { value: string }): Promise<{ value: string }> {
    console.log('ECHO', options);
    return options;
  }

  async showBannerView(options: BannerViewOptions): Promise<void> {
    console.warn('[YandexAds] showBannerView is not supported on web.', options);
  }

  async hideBannerView(): Promise<void> {
    console.warn('[YandexAds] hideBannerView is not supported on web.');
  }
}
