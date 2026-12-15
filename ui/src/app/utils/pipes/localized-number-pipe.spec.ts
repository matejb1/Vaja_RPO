import { TestBed } from '@angular/core/testing';
import { registerLocaleData } from '@angular/common';
import localeSl from '@angular/common/locales/sl';
import { LanguageService } from '../../core/services/language.service';
import { LocalizedNumberPipe } from './localized-number-pipe';

describe('LocalizedNumberPipe', () => {
  it('formats number by language', () => {
    registerLocaleData(localeSl);
    let language = 'sl';
    TestBed.configureTestingModule({
      providers: [{ provide: LanguageService, useValue: { getCurrentLanguage: () => language } }],
    });
    const pipe = TestBed.runInInjectionContext(() => new LocalizedNumberPipe());

    expect(pipe.transform(1234567.5)).toBe('1.234.567,50');
    language = 'en';
    expect(pipe.transform(1234567.5)).toBe('1,234,567.50');
  });
});