import { Component } from '@angular/core';
import { TranslatePipe } from '@ngx-translate/core';

@Component({
  imports: [TranslatePipe],
  selector: 'app-terms-page',
  styleUrl: './terms-page.css',
  templateUrl: './terms-page.html',
})
export class TermsPage {
  readonly sections = [1, 2, 3, 4, 5, 6, 7];
}