const isCloudflare = window.location.hostname.endsWith("trycloudflare.com");

export const API_BASE_URL = isCloudflare
    ? "https://reaches-eugene-strap-starring.trycloudflare.com/api"
    : `${window.location.protocol}//${window.location.hostname}:3000/api`;