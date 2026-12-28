import { Component } from '@angular/core';
import { TranslatePipe } from '@ngx-translate/core';

// A section of the terms: key in the translations and its icon
interface TermsSection {
  id: string;
  icon: string;
}

@Component({
  imports: [TranslatePipe],
  selector: 'app-terms-page',
  styleUrl: './terms-page.css',
  templateUrl: './terms-page.html',
})
export class TermsPage {
  readonly sections: TermsSection[] = [
    { id: 's1', icon: 'ti-info-circle' },
    { id: 's2', icon: 'ti-shopping-cart' },
    { id: 's3', icon: 'ti-credit-card' },
    { id: 's4', icon: 'ti-truck-delivery' },
    { id: 's5', icon: 'ti-arrow-back-up' },
    { id: 's6', icon: 'ti-shield-check' },
    { id: 's7', icon: 'ti-lock' },
  ];
}