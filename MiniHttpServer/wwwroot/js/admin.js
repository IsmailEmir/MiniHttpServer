const cardsElement = document.getElementById("cards");
const statusElement = document.getElementById("status");
const countElement = document.getElementById("count");
const titleElement = document.getElementById("editor-title");
const deleteButton = document.getElementById("delete");
const form = document.getElementById("cardForm");

let selectedId = null;
let quillInstances = {};
let saveInFlight = false;

function showStatus(message, isError = false) {
    statusElement.textContent = message;
    statusElement.className = isError ? "error" : "success";
}

async function request(url, options = {}) {
    const response = await fetch(url, {
        ...options,
        headers: {...(options.headers || {})}
    });
    const text = await response.text();
    if (!response.ok) {
        throw new Error("HTTP " + response.status + ": " + text);
    }
    return text;
}

async function loadCards() {
    showStatus("Загрузка списка...");
    try {
        const response = await fetch("/cards/api");
        if (!response.ok) throw new Error("HTTP " + response.status);
        const cards = await response.json();
        cardsElement.replaceChildren();
        countElement.textContent = "Всего карт: " + cards.length;
        for (const card of cards) {
            const button = document.createElement("button");
            button.className = "card-item";
            button.textContent = "#" + card.id + " - " + (card.title || "Без названия") + " (№" + card.cardNumber + ")";
            button.addEventListener("click", () => {
                selectedId = card.id;
                populateForm(card);
                titleElement.textContent = "Редактирование карты #" + card.id;
                deleteButton.disabled = false;
                document.querySelectorAll(".card-item").forEach(b => b.classList.remove("selected"));
                button.classList.add("selected");
                showStatus("Карта выбрана.");
            });
            cardsElement.appendChild(button);
        }
        showStatus("Список загружен.");
    } catch (error) {
        showStatus("Ошибка загрузки: " + error.message, true);
    }
}

function initQuill() {
    const quillElements = [
        {id: "editor-TextStyled", field: "TextStyled"},
        {id: "editor-DeployBoxStyled", field: "DeployBoxStyled"},
        {id: "editor-EpicActionStyled", field: "EpicActionStyled"}
    ];
    quillElements.forEach(({id, field}) => {
        quillInstances[field] = new Quill("#" + id, {
            theme: "snow",
            placeholder: "Введите текст...",
            modules: {
                toolbar: [
                    ["bold", "italic", "underline", "strike"],
                    [{header: [1, 2, 3, false]}],
                    [{list: "ordered"}, {list: "bullet"}],
                    [{color: []}, {background: []}],
                    ["blockquote", "link"],
                    ["clean"]
                ]
            }
        });
    });
}

function getFieldValue(fieldName) {
    const el = document.getElementById("field-" + fieldName);
    if (!el) return undefined;
    if (el.type === "checkbox") return el.checked;
    if (el.type === "number") {
        const val = el.value.trim();
        if (val === "") return null;
        return parseInt(val, 10);
    }
    return el.value.trim() === "" ? null : el.value;
}

function setFieldValue(fieldName, value) {
    const el = document.getElementById("field-" + fieldName);
    if (!el) return;
    if (el.type === "checkbox") {
        el.checked = value === true;
        return;
    }
    if (el.type === "number") {
        el.value = value !== null && value !== undefined && value !== "" ? value : "";
        return;
    }
    el.value = value !== null && value !== undefined ? value : "";
}

function populateForm(card) {
    const fields = [
        "Id", "CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power",
        "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil",
        "CardCount", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
        "EpicAction", "EpicActionStyled", "Rarity", "Arena", "UpgradePower",
        "UpgradeHp", "TypeId", "Type2Id", "ExpansionId", "VariantOfId",
        "Locale", "CreatedAt", "UpdatedAt", "PublishedAt",
        "CardImageUrl", "CardBackImageUrl"
    ];
    fields.forEach(field => {
        const camelField = field.charAt(0).toLowerCase() + field.slice(1);
        const value = card[field] !== undefined ? card[field] : card[camelField];
        if (value !== undefined) setFieldValue(field, value);
    });
    if (quillInstances.TextStyled) quillInstances.TextStyled.root.innerHTML = card.TextStyled || "";
    if (quillInstances.DeployBoxStyled) quillInstances.DeployBoxStyled.root.innerHTML = card.DeployBoxStyled || "";
    if (quillInstances.EpicActionStyled) quillInstances.EpicActionStyled.root.innerHTML = card.EpicActionStyled || "";
    updateImagePreview("CardImageUrl", card.CardImageUrl);
    updateImagePreview("CardBackImageUrl", card.CardBackImageUrl);
}

function updateImagePreview(fieldName, url) {
    const previewEl = document.getElementById("preview-" + fieldName);
    if (!previewEl) return;

    const value = typeof url === "string" ? url.trim() : "";
    if (!value) {
        previewEl.className = "image-preview empty";
        previewEl.textContent = "Нет превью";
        return;
    }

    let parsedUrl;
    try {
        parsedUrl = new URL(value, window.location.href);
    } catch {
        previewEl.className = "image-preview empty";
        previewEl.textContent = "Некорректный URL";
        return;
    }

    if (parsedUrl.protocol !== "http:" && parsedUrl.protocol !== "https:") {
        previewEl.className = "image-preview empty";
        previewEl.textContent = "Допустимы только HTTP/HTTPS ссылки";
        return;
    }

    const image = document.createElement("img");
    image.src = parsedUrl.href;
    image.alt = "Preview";
    previewEl.className = "image-preview";
    previewEl.replaceChildren(image);
}

function setupImagePreview(fieldName) {
    const inputEl = document.getElementById("field-" + fieldName);
    if (!inputEl) return;
    inputEl.addEventListener("input", () => {
        updateImagePreview(fieldName, inputEl.value);
    });
}

function clearForm() {
    selectedId = null;
    titleElement.textContent = "Создание карты";
    deleteButton.disabled = true;
    const defaultValues = {
        CardNumber: 0, Title: "", Subtitle: null, Artist: "",
        Cost: null, Hp: null, Power: null, Unique: false,
        Hyperspace: false, Showcase: false, CardUid: "", SerialCode: "",
        HasFoil: false, CardCount: 1, Text: null, TextStyled: "",
        DeployBox: null, DeployBoxStyled: "", EpicAction: null,
        EpicActionStyled: "", Rarity: null, Arena: null,
        UpgradePower: null, UpgradeHp: null, TypeId: null,
        Type2Id: null, ExpansionId: null, VariantOfId: null,
        Locale: "en", PublishedAt: null,
        CardImageUrl: null, CardBackImageUrl: null
    };
    Object.entries(defaultValues).forEach(([field, value]) => {
        setFieldValue(field, value);
    });
    if (quillInstances.TextStyled) quillInstances.TextStyled.root.innerHTML = "";
    if (quillInstances.DeployBoxStyled) quillInstances.DeployBoxStyled.root.innerHTML = "";
    if (quillInstances.EpicActionStyled) quillInstances.EpicActionStyled.root.innerHTML = "";
    updateImagePreview("CardImageUrl", null);
    updateImagePreview("CardBackImageUrl", null);
    document.querySelectorAll(".card-item").forEach(b => b.classList.remove("selected"));
    showStatus("Заполните данные новой карты.");
}

function collectCardFromForm() {
    const card = {};
    const fields = [
        "Id", "CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power",
        "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil",
        "CardCount", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
        "EpicAction", "EpicActionStyled", "Rarity", "Arena", "UpgradePower",
        "UpgradeHp", "TypeId", "Type2Id", "ExpansionId", "VariantOfId",
        "Locale", "CreatedAt", "UpdatedAt", "PublishedAt",
        "CardImageUrl", "CardBackImageUrl"
    ];
    // Id, CreatedAt и UpdatedAt назначаются сервером (БД/маршрут),
    // их не надо слать клиентом - особенно null для новой карточки,
    // который ломает десериализацию не-nullable полей Card (int Id, DateTime CreatedAt/UpdatedAt).
    const serverFields = ["Id", "CreatedAt", "UpdatedAt"];
    fields.forEach(field => {
        if (serverFields.includes(field)) return;
        card[field] = getFieldValue(field);
    });
    if (quillInstances.TextStyled) {
        card.TextStyled = quillInstances.TextStyled.root.innerHTML || "";
    }
    if (quillInstances.DeployBoxStyled) {
        card.DeployBoxStyled = quillInstances.DeployBoxStyled.root.innerHTML || "";
    }
    if (quillInstances.EpicActionStyled) {
        card.EpicActionStyled = quillInstances.EpicActionStyled.root.innerHTML || "";
    }
    return card;
}

function clearFieldErrors() {
    document.querySelectorAll(".field-error").forEach(e => e.remove());
    document.querySelectorAll("#cardForm input.error, #cardForm textarea.error, .quill-container.error").forEach(e => {
        e.classList.remove("error");
    });
}

function clearFieldError(fieldName) {
    const inputEl = document.getElementById("field-" + fieldName);
    if (inputEl) {
        inputEl.classList.remove("error");
        const next = inputEl.nextSibling;
        if (next && next.classList && next.classList.contains("field-error")) {
            next.remove();
        }
        return;
    }
    const quillEl = document.getElementById("editor-" + fieldName);
    if (quillEl) {
        quillEl.classList.remove("error");
        const next = quillEl.nextSibling;
        if (next && next.classList && next.classList.contains("field-error")) {
            next.remove();
        }
    }
}

function showFieldError(fieldName, message) {
    const inputEl = document.getElementById("field-" + fieldName);
    if (inputEl) {
        clearFieldError(fieldName);
        inputEl.classList.add("error");
        const errorDiv = document.createElement("div");
        errorDiv.className = "field-error visible";
        errorDiv.textContent = message;
        inputEl.parentNode.insertBefore(errorDiv, inputEl.nextSibling);
        return;
    }
    const quillEl = document.getElementById("editor-" + fieldName);
    if (quillEl) {
        clearFieldError(fieldName);
        quillEl.classList.add("error");
        const errorDiv = document.createElement("div");
        errorDiv.className = "field-error visible";
        errorDiv.textContent = message;
        quillEl.parentNode.insertBefore(errorDiv, quillEl.nextSibling);
    }
}

function parseServerFieldErrors(text) {
    const errors = [];
    const parts = String(text).split("; ");
    for (const part of parts) {
        const colonIdx = part.indexOf(": ");
        if (colonIdx > 0) {
            const field = part.substring(0, colonIdx).trim();
            const message = part.substring(colonIdx + 2).trim();
            errors.push({field: field, message: message});
        }
    }
    return errors;
}

function validateCard(card) {
    const errors = [];

    function add(field, message) {
        errors.push({field: field, message: message});
    }

    if (card.CardNumber === null || card.CardNumber === undefined || card.CardNumber <= 0) {
        add("CardNumber", "CardNumber must be greater than 0");
    }
    if (!card.Title || card.Title.trim() === "") add("Title", "Title is required");
    else if (card.Title.length > 200) add("Title", "Title cannot exceed 200 characters");
    if (!card.Artist || card.Artist.trim() === "") add("Artist", "Artist is required");
    else if (card.Artist.length > 100) add("Artist", "Artist cannot exceed 100 characters");
    if (!card.CardUid || card.CardUid.trim() === "") add("CardUid", "CardUid is required");
    else if (card.CardUid.length > 50) add("CardUid", "CardUid cannot exceed 50 characters");
    if (card.Subtitle && card.Subtitle.length > 200) add("Subtitle", "Subtitle cannot exceed 200 characters");
    if (card.SerialCode && card.SerialCode.length > 20) add("SerialCode", "SerialCode cannot exceed 20 characters");
    if (card.Locale && card.Locale.length > 10) add("Locale", "Locale cannot exceed 10 characters");
    if (card.Rarity && card.Rarity.length > 60) add("Rarity", "Rarity cannot exceed 60 characters");
    if (card.Arena && card.Arena.length > 60) add("Arena", "Arena cannot exceed 60 characters");
    if (card.CardCount === null || card.CardCount === undefined || card.CardCount < 1) {
        add("CardCount", "CardCount must be at least 1");
    }
    if (card.Cost !== null && card.Cost !== undefined && card.Cost < 0) {
        add("Cost", "Cost must be non-negative");
    }
    if (card.Hp !== null && card.Hp !== undefined && card.Hp < 0) {
        add("Hp", "Hp must be non-negative");
    }
    if (card.Power !== null && card.Power !== undefined && card.Power < 0) {
        add("Power", "Power must be non-negative");
    }
    if (card.UpgradePower !== null && card.UpgradePower !== undefined && card.UpgradePower < 0) {
        add("UpgradePower", "UpgradePower must be non-negative");
    }
    if (card.UpgradeHp !== null && card.UpgradeHp !== undefined && card.UpgradeHp < 0) {
        add("UpgradeHp", "UpgradeHp must be non-negative");
    }
    if (card.CardImageUrl && card.CardImageUrl.trim() !== "") {
        try {
            const url = new URL(card.CardImageUrl);
            if (url.protocol !== "http:" && url.protocol !== "https:") {
                add("CardImageUrl", "CardImageUrl must be a valid HTTP/HTTPS URL");
            }
        } catch {
            add("CardImageUrl", "CardImageUrl must be a valid URL");
        }
    }
    if (card.CardBackImageUrl && card.CardBackImageUrl.trim() !== "") {
        try {
            const url = new URL(card.CardBackImageUrl);
            if (url.protocol !== "http:" && url.protocol !== "https:") {
                add("CardBackImageUrl", "CardBackImageUrl must be a valid HTTP/HTTPS URL");
            }
        } catch {
            add("CardBackImageUrl", "CardBackImageUrl must be a valid URL");
        }
    }
    // TextStyled, DeployBoxStyled, EpicActionStyled are NOT required - no emptiness check added.
    return errors;
}

document.getElementById("create").addEventListener("click", clearForm);

document.getElementById("save").addEventListener("click", async () => {
    if (saveInFlight) return;
    const saveBtn = document.getElementById("save");
    const originalText = saveBtn.textContent;

    try {
        saveInFlight = true;
        saveBtn.disabled = true;
        saveBtn.textContent = "Сохранение…";

        clearFieldErrors();

        const card = collectCardFromForm();
        const validationErrors = validateCard(card);
        if (validationErrors.length > 0) {
            validationErrors.forEach(e => showFieldError(e.field, e.message));
            showStatus("Ошибка валидации: " + validationErrors.map(e => e.message).join("; "), true);
            return;
        }
        const isNew = selectedId === null;
        const url = isNew ? "/cards/api" : "/cards/api/" + selectedId;
        const method = isNew ? "POST" : "PUT";
        const result = await request(url, {
            method,
            headers: {"Content-Type": "application/json"},
            body: JSON.stringify(card)
        });
        showStatus(result);
        await loadCards();
        if (isNew) {
            selectedId = null;
            titleElement.textContent = "Редактор карты";
            deleteButton.disabled = true;
        }
    } catch (error) {
        const msg = error.message;
        const httpMatch = msg.match(/^HTTP (\d+): (.*)$/);
        if (httpMatch && httpMatch[1] === "400") {
            const body = httpMatch[2];
            const fieldErrors = parseServerFieldErrors(body);
            clearFieldErrors();
            if (fieldErrors.length > 0) {
                fieldErrors.forEach(e => showFieldError(e.field, e.message));
                showStatus("Ошибка сохранения: " + fieldErrors.map(e => e.message).join("; "), true);
            } else {
                showStatus("Ошибка сохранения: " + msg, true);
            }
        } else {
            showStatus("Ошибка сохранения: " + msg, true);
        }
    } finally {
        saveInFlight = false;
        saveBtn.disabled = false;
        saveBtn.textContent = originalText;
    }
});

deleteButton.addEventListener("click", async () => {
    if (selectedId === null) return;
    if (!confirm("Удалить карту #" + selectedId + "?")) return;
    try {
        const result = await request("/cards/api/" + selectedId, {method: "DELETE"});
        showStatus(result);
        selectedId = null;
        titleElement.textContent = "Редактор карты";
        deleteButton.disabled = true;
        clearForm();
        await loadCards();
    } catch (error) {
        showStatus("Ошибка удаления: " + error.message, true);
    }
});

document.getElementById("reload").addEventListener("click", loadCards);
setupImagePreview("CardImageUrl");
setupImagePreview("CardBackImageUrl");
initQuill();
loadCards();
// --- Expansion form handlers ---

const expansionForm = document.getElementById("expansionForm");
const expansionStatus = document.getElementById("expansionStatus");
const expansionSaveBtn = document.getElementById("expansionSave");
let expansionSaveInFlight = false;

if (expansionForm) {
    expansionForm.addEventListener("submit", async (e) => {
        e.preventDefault();

        if (expansionSaveInFlight) return;

        expansionSaveInFlight = true;
        expansionSaveBtn.disabled = true;
        expansionSaveBtn.textContent = "Сохранение…";

        try {
            // Collect form data
            const name = document.getElementById("field-ExpansionName").value.trim();
            const code = document.getElementById("field-ExpansionCode").value.trim();
            const releasedAt = document.getElementById("field-ExpansionReleasedAt")?.value || null;
            const description = document.getElementById("field-ExpansionDescription").value.trim();

            // Validate required fields
            const errors = [];

            if (!name) errors.push("Название обязательно");
            else if (name.length > 100) errors.push("Название не может превышать 100 символов");

            if (!code) errors.push("Код обязателен");
            else if (code.length > 20) errors.push("Код не может превышать 20 символов");

            if (errors.length > 0) {
                expansionStatus.textContent = "Ошибка валидации: " + errors.join("; ");
                expansionStatus.className = "error";
                return;
            }

            const formData = {
                Name: name,
                Code: code,
                ReleasedAt: releasedAt || null,
                Description: description || null
            };

            const response = await fetch("/expansions/api", {
                method: "POST",
                headers: {
                    "Content-Type": "application/json"
                },
                body: JSON.stringify(formData)
            });

            const text = await response.text();

            if (!response.ok) {
                // Try to parse server-side validation errors
                let errorMsg = text;
                try {
                    const parsed = JSON.parse(text);
                    errorMsg = parsed?.message || text;
                } catch {
                }

                if (response.status === 409) {
                    expansionStatus.textContent = "Ошибка: " + errorMsg;
                    expansionStatus.className = "error";
                } else if (response.status === 400) {
                    expansionStatus.textContent = "Ошибка валидации: " + errorMsg;
                    expansionStatus.className = "error";
                } else {
                    expansionStatus.textContent = "Ошибка: " + errorMsg;
                    expansionStatus.className = "error";
                }
                return;
            }

            expansionStatus.textContent = "Экспансия успешно создана!";
            expansionStatus.className = "success";

            // Clear only expansionForm, not cardForm
            expansionForm.reset();

        } catch (error) {
            expansionStatus.textContent = "Ошибка: " + error.message;
            expansionStatus.className = "error";
        } finally {
            expansionSaveInFlight = false;
            expansionSaveBtn.disabled = false;
            expansionSaveBtn.textContent = "Сохранить";
        }
    });
}

// --- Load expansions list ---

async function loadExpansions() {
    const expansionsCount = document.getElementById("expansionCount");
    const expansionsElement = document.getElementById("expansions");
    const expansionStatus = document.getElementById("expansionStatus");

    try {
        expansionsCount.textContent = "Загрузка…";

        const response = await fetch("/expansions/api");
        if (!response.ok) {
            throw new Error("HTTP " + response.status);
        }

        const expansions = await response.json();

        expansionsCount.textContent = "Экспансий: " + expansions.length;

        expansionsElement.replaceChildren();

        if (expansions.length === 0) {
            expansionsElement.innerHTML = "<p>Экспансий нет</p>";
            return;
        }

        for (const expansion of expansions) {
            const button = document.createElement("button");
            button.className = "expansion-item";
            button.textContent = "#" + expansion.id + " - " + (expansion.name || "Без названия");
            button.addEventListener("click", () => {
                // Can be extended to fill form with expansion data
                expansionStatus.textContent = "Выбрано: #" + expansion.id;
            });
            expansionsElement.appendChild(button);
        }

        expansionStatus.textContent = "Список загружен";
        expansionStatus.className = "success";
    } catch (error) {
        expansionsCount.textContent = "Ошибка загрузки";
        expansionsCount.className = "error";
        if (expansionStatus) {
            expansionStatus.textContent = "Ошибка: " + error.message;
            expansionStatus.className = "error";
        }
    }
}

// Connect "Обновить список" button
const expansionReload = document.getElementById("expansionReload");
if (expansionReload) {
    expansionReload.addEventListener("click", (e) => {
        e.preventDefault();
        loadExpansions();
    });
}

// Load expansions on page init
if (document.getElementById("expansionForm")) {
    loadExpansions();
}
