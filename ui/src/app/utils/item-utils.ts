import { ItemDetailDTO, ItemDTO } from '../api';

// Returns the short description in the given language, English is the default
export function getShortDescription(item: ItemDTO, language: string): string {
  switch (language) {
    case 'sl': return item.shortDescriptionSl ?? '';
    case 'de': return item.shortDescriptionDe ?? '';
    default: return item.shortDescriptionEn ?? '';
  }
}

// Returns the long description in the given language, English is the default
export function getLongDescription(item: ItemDetailDTO, language: string): string {
  switch (language) {
    case 'sl': return item.longDescriptionSl ?? '';
    case 'de': return item.longDescriptionDe ?? '';
    default: return item.longDescriptionEn ?? '';
  }
}
