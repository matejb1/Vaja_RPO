const PNG_DATA_URL_PREFIX = 'data:image/png;base64,';

// Converts a base64 image from the backend to a value for <img src>. All images are PNG.
export function toPngDataUrl(base64: string | null | undefined): string | null {
  return base64 ? PNG_DATA_URL_PREFIX + base64 : null;
}