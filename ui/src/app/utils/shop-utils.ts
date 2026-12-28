import { ShopDetailsDTO } from '../api';

// Working hours of a shop in the given language (sl, en or de)
export function workingHoursIn(shop: ShopDetailsDTO, language: string): string | undefined {
  switch (language) {
    case 'sl': return shop.workingHoursSi;
    case 'de': return shop.workingHoursDe;
    default: return shop.workingHoursEn;
  }
}
