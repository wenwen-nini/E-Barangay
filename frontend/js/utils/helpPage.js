export function initializeHelpPage(topics, portalName) {
    const container = document.getElementById("help-card-container");
    const searchInput = document.getElementById("search");
    const topicEmptyState = document.getElementById("help-topics-empty");
    const faqEmptyState = document.getElementById("help-faq-empty");
    const questions = Array.from(document.querySelectorAll(".questions"));

    if (!container || !searchInput || !topicEmptyState || !faqEmptyState) {
        throw new Error("Help page is missing required search or result elements.");
    }

    const iconDirectory = new URL(
        `../../assets/icons/${portalName}/Help & Support Page/`,
        import.meta.url
    );

    const cards = Object.values(topics).map(item => {
        const card = document.createElement("a");
        card.href = item.href;
        card.className = "help-card";
        card.dataset.search = `${item.title} ${item.description} ${item.action}`.toLowerCase();

        const header = document.createElement("div");
        header.className = "help-card-header";

        const iconContainer = document.createElement("div");
        iconContainer.className = "help-icon";

        const icon = document.createElement("img");
        icon.src = new URL(item.icon, iconDirectory).href;
        icon.alt = "";
        iconContainer.append(icon);

        const title = document.createElement("h3");
        title.textContent = item.title;
        header.append(iconContainer, title);

        const description = document.createElement("p");
        description.className = "help-description";
        description.textContent = item.description;

        const action = document.createElement("div");
        action.className = "help-card-action";

        const actionText = document.createElement("strong");
        actionText.textContent = item.action.replace(/\s*→\s*$/, "").trim();

        const arrow = document.createElement("span");
        arrow.textContent = "→";
        action.append(actionText, arrow);

        card.append(header, description, action);
        return card;
    });

    container.replaceChildren(...cards);

    function filterHelpContent() {
        const query = searchInput.value.trim().toLowerCase();
        let visibleTopics = 0;
        let visibleQuestions = 0;

        for (const card of cards) {
            const isMatch = card.dataset.search.includes(query);
            card.hidden = !isMatch;
            visibleTopics += Number(isMatch);
        }

        for (const question of questions) {
            const isMatch = question.textContent.toLowerCase().includes(query);
            question.hidden = !isMatch;
            visibleQuestions += Number(isMatch);
        }

        topicEmptyState.hidden = query.length === 0 || visibleTopics > 0;
        faqEmptyState.hidden = query.length === 0 || visibleQuestions > 0;
    }

    searchInput.addEventListener("input", filterHelpContent);
    filterHelpContent();
}
