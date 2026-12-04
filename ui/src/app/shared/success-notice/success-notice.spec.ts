import { ComponentFixture, TestBed } from '@angular/core/testing';
import { SuccessNotice } from './success-notice';

describe('SuccessNotice', () => {
  let component: SuccessNotice;
  let fixture: ComponentFixture<SuccessNotice>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [SuccessNotice],
    }).compileComponents();

    fixture = TestBed.createComponent(SuccessNotice);
    component = fixture.componentInstance;
    await fixture.whenStable();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
