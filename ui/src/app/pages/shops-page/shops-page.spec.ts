import { ComponentFixture, TestBed } from '@angular/core/testing';
import { ShopsPage } from './shops-page';
import { TranslatePipe } from '@ngx-translate/core';

describe('ShopsPage', () => {
  let component: ShopsPage;
  let fixture: ComponentFixture<ShopsPage>;

  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [ShopsPage, TranslatePipe],
    }).compileComponents();

    fixture = TestBed.createComponent(ShopsPage);
    component = fixture.componentInstance;
    await fixture.whenStable();
  });

  it('should create', () => {
    expect(component).toBeTruthy();
  });
});
