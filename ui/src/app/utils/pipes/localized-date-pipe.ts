import { inject, Pipe, PipeTransform } from '@angular/core';
import { formatDate } from '@angular/common';
import { LanguageService } from '../../core/services/language.service';
import { DATE_FORMATS } from './date-formats';

@Pipe({
  name: 'localizedDate',
  pure: false,
})
export class LocalizedDatePipe implements PipeTransform {
  private languageService: LanguageService = inject(LanguageService);

  transform(value: string | number | Date | null | undefined): string {
    if (value === null || value === undefined || value === '') {
      return '';
    }
    const language = this.languageService.getCurrentLanguage();
    return formatDate(value, DATE_FORMATS[language] ?? DATE_FORMATS['en'], language);
  }
}
