import { Component, input, linkedSignal, model } from '@angular/core';

export interface FilterOption {
  id: number;
  label: string;
}

@Component({
  selector: 'app-filter-pills',
  imports: [],
  templateUrl: './filter-pills.html',
  styleUrl: './filter-pills.css',
})
export class FilterPills {
  readonly label = input.required<string>();
  readonly options = input.required<FilterOption[]>();
  readonly selected = model<number[]>([]);

  // remembers every pill that was selected, so only those bounce when they are cleared
  private readonly everSelected = linkedSignal<number[], number[]>({
    source: this.selected,
    computation: (selected, previous) => [...new Set([...(previous?.value ?? []), ...selected])],
  });

  isSelected(id: number): boolean {
    return this.selected().includes(id);
  }

  wasSelected(id: number): boolean {
    return this.everSelected().includes(id);
  }

  toggle(id: number): void {
    this.selected.update(ids => ids.includes(id) ? ids.filter(other => other !== id) : [...ids, id]);
  }
}