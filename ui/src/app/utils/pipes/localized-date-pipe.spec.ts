import { TestBed } from '@angular/core/testing';
import { registerLocaleData } from '@angular/common';
import localeSl from '@angular/common/locales/sl';
import localeDe from '@angular/common/locales/de';
import { LanguageService } from '../../core/services/language.service';
import { LocalizedDatePipe } from './localized-date-pipe';

describe('LocalizedDatePipe', () => {
  let language = 'sl';
  let pipe: LocalizedDatePipe;

  beforeAll(() => {
    registerLocaleData(localeSl);
    registerLocaleData(localeDe);
  });

  beforeEach(() => {
    TestBed.configureTestingModule({
      providers: [{ provide: LanguageService, useValue: { getCurrentLanguage: () => language } }],
    });
    pipe = TestBed.runInInjectionContext(() => new LocalizedDatePipe());
  });

  it('formats date by selected language', () => {
    const date = new Date(2026, 10, 26);
    language = 'sl';
    expect(pipe.transform(date)).toBe('26. 11. 2026');
    language = 'de';
    expect(pipe.transform(date)).toBe('26.11.2026');
    language = 'en';
    expect(pipe.transform(date)).toBe('11/26/2026');
  });

  it('returns empty string for empty value', () => {
    expect(pipe.transform(null)).toBe('');
  });
});