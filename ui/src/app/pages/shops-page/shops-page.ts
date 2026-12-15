import { Component } from '@angular/core';
import { RouterLink } from '@angular/router'; 
import { TranslatePipe } from '@ngx-translate/core';

@Component({
  imports: [RouterLink, TranslatePipe],
  selector: 'app-shops-page',
  styleUrl: './shops-page.css',
  templateUrl: './shops-page.html',
})
export class ShopsPage {}
