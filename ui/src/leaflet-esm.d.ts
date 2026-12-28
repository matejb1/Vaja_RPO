// Leaflet's ESM build has the same API as the main package
declare module 'leaflet/dist/leaflet-src.esm.js' {
  export * from 'leaflet';
}