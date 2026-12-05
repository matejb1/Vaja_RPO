import { TestBed } from '@angular/core/testing';
import { registerLocaleData } from '@angular/common';
import localeSl from '@angular/common/locales/sl';
import localeDe from '@angular/common/locales/de';
import { LanguageService } from '../../core/services/language.service';
import { LocalizedDateTimePipe } from './localized-date-time-pipe';

describe('LocalizedDateTimePipe', () => {
  let language = 'sl';
  let pipe: LocalizedDateTimePipe;

  beforeAll(() => {
    registerLocaleData(localeSl);
    registerLocaleData(localeDe);
  });

  beforeEach(() => {
    TestBed.configureTestingModule({
      providers: [{ provide: LanguageService, useValue: { getCurrentLanguage: () => language } }],
    });
    pipe = TestBed.runInInjectionContext(() => new LocalizedDateTimePipe());
  });

  it('formats date and time by selected language', () => {
    const date = new Date(2026, 10, 26, 14, 30, 59);
    language = 'sl';
    expect(pipe.transform(date)).toBe('26. 11. 2026 14:30');
    language = 'de';
    expect(pipe.transform(date)).toBe('26.11.2026 14:30');
  });

  it('returns empty string for empty value', () => {
    expect(pipe.transform(undefined)).toBe('');
  });
});