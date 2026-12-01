const isCloudflare = window.location.hostname.endsWith("trycloudflare.com");

export const API_BASE_URL = isCloudflare
    ? "https://rating-fewer-magnet-governing.trycloudflare.com/api"
    : `${window.location.protocol}//${window.location.hostname}:3000/api`;