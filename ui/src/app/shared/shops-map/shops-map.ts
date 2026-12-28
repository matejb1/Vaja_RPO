import { afterNextRender, Component, DestroyRef, effect, ElementRef, inject, input, signal, untracked, viewChild, ViewEncapsulation } from '@angular/core';
import { TranslatePipe } from '@ngx-translate/core';
// ESM build of Leaflet, types come from @types/leaflet (see leaflet-esm.d.ts)
import * as L from 'leaflet/dist/leaflet-src.esm.js';
import { ShopDetailsDTO } from '../../api';
import { LanguageService } from '../../core/services/language.service';
import { workingHoursIn } from '../../utils/shop-utils';

// Middle of Slovenia, shown until the shops are loaded
const SLOVENIA: L.LatLngTuple = [46.12, 14.82];

const MARKER_ICON = L.divIcon({
  className: 'shop-marker',
  html: '<span class="shop-marker-pin"><i class="ti ti-paw" aria-hidden="true"></i></span>',
  iconSize: [40, 40],
  iconAnchor: [20, 46],
  popupAnchor: [0, -44],
});

// Free OpenStreetMap map (Leaflet) with a marker for every shop
@Component({
  selector: 'app-shops-map',
  imports: [TranslatePipe],
  templateUrl: './shops-map.html',
  styleUrl: './shops-map.css',
  encapsulation: ViewEncapsulation.None,
})
export class ShopsMap {
  private readonly languageService = inject(LanguageService);
  private readonly container = viewChild.required<ElementRef<HTMLElement>>('map');

  readonly shops = input.required<ShopDetailsDTO[]>();

  private map?: L.Map;
  private readonly markerLayer = L.layerGroup();
  private readonly markers = new Map<number, L.Marker>();
  private readonly ready = signal(false);
  private fitted = false;

  constructor() {
    // the map needs its element on the page
    afterNextRender(() => {
      this.map = L.map(this.container().nativeElement, { scrollWheelZoom: false }).setView(SLOVENIA, 8);
      L.tileLayer('https://tile.openstreetmap.org/{z}/{x}/{y}.png', {
        maxZoom: 19,
        attribution: '&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a>',
      }).addTo(this.map);
      this.markerLayer.addTo(this.map);
      this.ready.set(true);
    });
    inject(DestroyRef).onDestroy(() => this.map?.remove());

    // markers again when the shops or the language change
    effect(() => {
      if (this.ready()) {
        this.drawMarkers(this.shops(), this.languageService.getCurrentLanguage());
      }
    });
  }

  // moves the map to the shop and opens its popup
  showShop(id: number | undefined): void {
    const marker = id === undefined ? undefined : this.markers.get(id);
    if (!this.map || !marker) {
      return;
    }
    const reduceMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
    this.container().nativeElement.scrollIntoView({ behavior: reduceMotion ? 'auto' : 'smooth', block: 'center' });
    this.map.once('moveend', () => marker.openPopup());
    this.map.flyTo(marker.getLatLng(), 15, { animate: !reduceMotion, duration: 1.2 });
  }

  private drawMarkers(shops: ShopDetailsDTO[], language: string): void {
    this.markerLayer.clearLayers();
    this.markers.clear();

    for (const shop of shops) {
      if (shop.id === undefined || shop.latitude === undefined || shop.longitude === undefined) {
        continue;
      }
      const marker = L.marker([shop.latitude, shop.longitude], { icon: MARKER_ICON, title: shop.name, alt: shop.name })
        .bindPopup(this.popupContent(shop, language))
        .addTo(this.markerLayer);
      this.markers.set(shop.id, marker);
    }

    // all shops visible at the start, not again when only the language changes
    if (!this.fitted && this.markers.size > 0) {
      const bounds = L.latLngBounds(Array.from(this.markers.values(), marker => marker.getLatLng()));
      untracked(() => this.map?.fitBounds(bounds, { padding: [48, 48], maxZoom: 14 }));
      this.fitted = true;
    }
  }

  // built from elements, so names from the database cannot add HTML
  private popupContent(shop: ShopDetailsDTO, language: string): HTMLElement {
    const box = document.createElement('div');
    box.className = 'shop-popup';

    const name = document.createElement('strong');
    name.textContent = shop.name ?? '';
    const hours = document.createElement('span');
    hours.textContent = workingHoursIn(shop, language) ?? '';
    const phone = document.createElement('a');
    phone.href = 'tel:' + (shop.phone ?? '').replace(/\s/g, '');
    phone.textContent = shop.phone ?? '';

    box.append(name, hours, phone);
    return box;
  }
}
