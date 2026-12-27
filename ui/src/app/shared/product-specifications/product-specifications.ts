import { Component, computed, inject, input } from '@angular/core';
import { TranslatePipe } from '@ngx-translate/core';
import { ItemSpecificationDTO } from '../../api';
import { LanguageService } from '../../core/services/language.service';
import { getSpecificationName } from '../../utils/specification-utils';

@Component({
  imports: [TranslatePipe],
  selector: 'app-product-specifications',
  styleUrl: './product-specifications.css',
  templateUrl: './product-specifications.html',
})
export class ProductSpecifications {
  private readonly languageService: LanguageService = inject(LanguageService);

  readonly specifications = input<ItemSpecificationDTO[]>([]);
  // in years, 0 means no warranty
  readonly warranty = input<number>(0);

  // table rows, the name is in the current language
  readonly rows = computed(() =>
    this.specifications().map(specification => ({
      name: getSpecificationName(specification, this.languageService.getCurrentLanguage()),
      value: specification.value ?? '',
    })),
  );
}