import { ItemSpecificationDTO } from '../api';

// Returns the specification name in the given language, English is the default
export function getSpecificationName(specification: ItemSpecificationDTO, language: string): string {
  switch (language) {
    case 'sl': return specification.keySl ?? '';
    case 'de': return specification.keyDe ?? '';
    default: return specification.keyEn ?? '';
  }
}