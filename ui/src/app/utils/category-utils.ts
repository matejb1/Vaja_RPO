import { CategoryDTO } from '../api';

// Returns the category name in the given language, English is the default
export function getCategoryName(category: CategoryDTO, language: string): string {
  switch (language) {
    case 'sl': return category.nameSi ?? '';
    case 'de': return category.nameDe ?? '';
    default: return category.nameEn ?? '';
  }
}