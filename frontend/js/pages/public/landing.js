import { getPublicDocuments } from "../../services/documentServices.js";
import { documents as documentConfig } from "../../config/documentConfig.js";

const documentIcons = {
    "Barangay Clearance": "Barangay Clearance (landing page).png",
    "Certificate of Residency": "Certificate of Residency (landing page).png",
    "Certificate of Indigency": "Certificate of Indigency (landing page).png",
    "Barangay Business Clearance": "Barangay Business Clearance (landing page).png",
    "Certificate of Good Moral Character": "Certificate of Good Moral Character (landing page).png",
    "Barangay Certification": "Barangay Certification (landing page).png"
};

const documentDescriptions = new Map(
    documentConfig.map(({ document_name, description }) => [document_name, description])
);
const defaultDescription = "Description not available.";
const documentList = document.getElementById("document-list");
const iconDirectory = new URL(
    "../../../assets/icons/Landing Page/Available Documents Section/",
    import.meta.url
);
const defaultIconPath = new URL("default.svg", iconDirectory).href;

function displayDocuments(data) {
    documentList.replaceChildren();

    data.forEach(item => {
        const card = document.createElement("div");
        card.classList.add("document-card");

        const image = document.createElement("img");
        const iconFile = documentIcons[item.document_name];
        image.src = iconFile ? new URL(iconFile, iconDirectory).href : defaultIconPath;
        image.alt = "";
        image.addEventListener("error", () => {
            if (image.src !== defaultIconPath) {
                image.src = defaultIconPath;
            }
        }, { once: true });

        const title = document.createElement("h3");
        title.textContent = item.document_name || "Document";

        const description = document.createElement("p");
        description.textContent = documentDescriptions.get(item.document_name)
            || item.description?.trim()
            || defaultDescription;

        card.append(image, title, description);

        documentList.appendChild(card);
    });
}

function displayDocumentMessage(message, role) {
    const messageElement = document.createElement("p");
    messageElement.className = "document-load-message";
    messageElement.setAttribute("role", role);
    messageElement.textContent = message;
    documentList.replaceChildren(messageElement);
}

async function loadDocuments() {
    try {
        const documents = await getPublicDocuments();

        if (!Array.isArray(documents)) {
            throw new Error("The public documents response was invalid.");
        }

        const sortedDocuments = [...documents]
            .sort((left, right) => String(left.document_name || "").localeCompare(
                String(right.document_name || ""),
                undefined,
                { sensitivity: "base" }
            ))
            .slice(0, 6);

        if (sortedDocuments.length === 0) {
            displayDocumentMessage("No documents are available to display.", "status");
            return;
        }

        displayDocuments(sortedDocuments);
    } catch (error) {
        console.error("Unable to load public documents:", error);
        displayDocumentMessage("Documents are temporarily unavailable. Please try again later.", "alert");
    }
}

loadDocuments();