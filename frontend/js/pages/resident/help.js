import { helpConfig } from "../../config/helpConfig.js";
import { initializeHelpPage } from "../../utils/helpPage.js";

document.addEventListener("DOMContentLoaded", () => {
    initializeHelpPage(helpConfig, "Resident Portal");
    window.finishPageSkeleton?.();
});

