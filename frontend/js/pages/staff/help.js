import { staffHelpConfig } from "../../config/helpConfig.js";
import { initializeHelpPage } from "../../utils/helpPage.js";

document.addEventListener("DOMContentLoaded", () => {
    initializeHelpPage(staffHelpConfig, "Staff Portal");
    window.finishPageSkeleton?.();
});

