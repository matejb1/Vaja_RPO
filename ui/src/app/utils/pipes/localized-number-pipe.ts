import { inject, Pipe, PipeTransform } from '@angular/core';
import { formatNumber } from '@angular/common';
import { LanguageService } from '../../core/services/language.service';

@Pipe({
  name: 'localizedNumber',
  pure: false
})
export class LocalizedNumberPipe implements PipeTransform {
  private languageService: LanguageService = inject(LanguageService);

  transform(value: number | string | null | undefined, digitInfo: string = '1.2-2'): string {
    if (value === null || value === undefined || value === '') {
      return '';
    }
    const number = Number(value);
    if (isNaN(number)) {
      return '';
    }
    const currentLanguage = this.languageService.getCurrentLanguage();
    return formatNumber(number, currentLanguage, digitInfo);
  }
}
