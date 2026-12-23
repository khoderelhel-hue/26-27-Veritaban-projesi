// =========================================================
// OTURUM VE DURUM
// =========================================================
let auth = null; // { username, role, header }

const state = {
    rooms: [],
    roomTypes: [],
    seasonalPrices: [],
    extraServices: [],
    employees: [],
    guests: [],
    reservations: [],
    stays: [],
    payments: [],
    serviceUsages: [],
    cleaningRecords: [],
    logs: [],
    guestAvailableRooms: [],
    guestReservations: []
};

const STAFF_VIEW_META = {
    rooms: { title: "Odalar", subtitle: "Anlık oda durumlarını görüntüle ve yönet." },
    reservations: { title: "Rezervasyonlar", subtitle: "Rezervasyon oluştur, onayla, düzenle veya Check-In başlat." },
    stays: { title: "Konaklama, Ek Hizmet & Ödeme", subtitle: "Check-Out, ek hizmet kaydı ve ödeme işlemleri." },
    cleaning: { title: "Temizlik Kayıtları", subtitle: "Oda temizlik görevlerini takip et ve güncelle." },
    guests: { title: "Misafirler", subtitle: "Kayıtlı misafir bilgilerini ekle ve düzenle." },
    catalog: { title: "Tanımlar & Personel", subtitle: "Personel, ek hizmet, sezon fiyatı ve oda tipleri." },
    logs: { title: "İşlem Logları", subtitle: "islem_log tablosundaki veritabanı değişiklik geçmişi." }
};

const GUEST_VIEW_META = {
    "guest-search": { title: "Müsait Oda Ara", subtitle: "Tarih ve kişi sayısı seçerek müsait odaları sorgula." },
    "guest-reservations": { title: "Rezervasyonlarım", subtitle: "Kendi rezervasyonlarını takip et, düzenle veya iptal et." },
    "guest-catalog": { title: "Fiyatlar & Ek Hizmetler", subtitle: "Oda tipleri, sezon fiyatları ve ek hizmet tarifeleri." },
    "guest-profile": { title: "Profil Oluştur", subtitle: "Rezervasyon yapabilmek için misafir bilgilerini kaydet." }
};

// =========================================================
// YARDIMCILAR
// =========================================================
function todayStr(offsetDays = 0) {
    const d = new Date();
    d.setDate(d.getDate() + offsetDays);
    const y = d.getFullYear();
    const m = String(d.getMonth() + 1).padStart(2, "0");
    const day = String(d.getDate()).padStart(2, "0");
    return `${y}-${m}-${day}`;
}

function escapeHtml(text) {
    return String(text ?? "")
        .replace(/&/g, "&amp;")
        .replace(/</g, "&lt;")
        .replace(/>/g, "&gt;")
        .replace(/"/g, "&quot;")
        .replace(/'/g, "&#39;");
}

function formatMoney(val) {
    return new Intl.NumberFormat("tr-TR", {
        style: "currency",
        currency: "TRY",
        maximumFractionDigits: 2
    }).format(Number(val) || 0);
}

function formatDateTime(val) {
    if (!val) return "—";
    return String(val).replace("T", " ").slice(0, 19);
}

function normKey(val) {
    return String(val ?? "")
        .toLowerCase()
        .replace(/ı/g, "i")
        .replace(/İ/g, "i")
        .replace(/ş/g, "s")
        .replace(/ğ/g, "g")
        .replace(/ü/g, "u")
        .replace(/ö/g, "o")
        .replace(/ç/g, "c")
        .trim();
}

function badgeHtml(status) {
    const key = normKey(status).replace(/\s+/g, "-");
    return `<span class="badge badge-${escapeHtml(key)}">${escapeHtml(status || "-")}</span>`;
}

function makeBasicAuth(username, password) {
    const bytes = new TextEncoder().encode(`${username}:${password}`);
    let bin = "";
    bytes.forEach(b => { bin += String.fromCharCode(b); });
    return "Basic " + btoa(bin);
}

let toastTimer = null;
function showToast(msg) {
    const el = document.getElementById("toast");
    el.textContent = msg;
    el.classList.add("show");
    clearTimeout(toastTimer);
    toastTimer = setTimeout(() => el.classList.remove("show"), 2800);
}

function showFeedback(elId, type, msg) {
    const el = document.getElementById(elId);
    el.className = `feedback ${type}`;
    el.textContent = msg;
    el.hidden = false;
}

function hideFeedback(elId) {
    document.getElementById(elId).hidden = true;
}

function getRoom(id) { return state.rooms.find(r => r.id === Number(id)); }
function getRoomType(id) { return state.roomTypes.find(t => t.id === Number(id)); }
function getGuest(id) { return state.guests.find(g => g.id === Number(id)); }
function getEmployee(id) { return state.employees.find(e => e.id === Number(id)); }
function getService(id) { return state.extraServices.find(s => s.id === Number(id)); }
function getReservation(id) { return state.reservations.find(r => r.id === Number(id)); }

function extractErrorMessage(status, text) {
    if (text) {
        try {
            const data = JSON.parse(text);
            if (typeof data === "string") return data;
            if (data.message) return data.message;
            if (data.detail) return data.detail;
            if (data.errors && typeof data.errors === "object") {
                return Object.values(data.errors).join(" | ");
            }
            if (data.error) return `${data.error} (${status})`;
        } catch {
            return text.slice(0, 260);
        }
    }
    return `İstek başarısız (HTTP ${status})`;
}

async function apiFetch(path, options = {}, overrideAuthHeader = null) {
    const headers = { ...(options.headers || {}) };
    if (options.body !== undefined && !headers["Content-Type"]) {
        headers["Content-Type"] = "application/json";
    }
    const authHeader = overrideAuthHeader !== null ? overrideAuthHeader : (auth ? auth.header : null);
    if (authHeader) {
        headers["Authorization"] = authHeader;
    }

    const res = await fetch(path, { ...options, headers });
    if (res.status === 204) return null;

    const text = await res.text();
    if (!res.ok) {
        const err = new Error(extractErrorMessage(res.status, text));
        err.status = res.status;
        throw err;
    }

    if (!text) return null;
    try {
        return JSON.parse(text);
    } catch {
        return text;
    }
}

// =========================================================
// ROL ALGILAMA, GİRİŞ & KAYIT
// =========================================================
async function detectRole(header) {
    const tryEndpoint = async (path) => {
        const res = await fetch(path, { headers: { Authorization: header } });
        return res.status;
    };

    const logStatus = await tryEndpoint("/api/operation-logs");
    if (logStatus === 401) throw new Error("Kullanıcı adı veya şifre hatalı.");
    if (logStatus >= 200 && logStatus < 300) return { role: "Yonetici", needsProfile: false };

    const stayStatus = await tryEndpoint("/api/stays");
    if (stayStatus === 401) throw new Error("Kullanıcı adı veya şifre hatalı.");
    if (stayStatus >= 200 && stayStatus < 300) return { role: "Resepsiyon", needsProfile: false };

    const cleanStatus = await tryEndpoint("/api/cleaning-records");
    if (cleanStatus === 401) throw new Error("Kullanıcı adı veya şifre hatalı.");
    if (cleanStatus >= 200 && cleanStatus < 300) return { role: "Kat Gorevlisi", needsProfile: false };

    const myResStatus = await tryEndpoint("/api/reservations/my");
    if (myResStatus === 401) throw new Error("Kullanıcı adı veya şifre hatalı.");
    if (myResStatus !== 403) {
        return { role: "Misafir", needsProfile: myResStatus >= 400 };
    }

    throw new Error("Hesap rolü tanınamadı veya yetkisiz.");
}

async function handleLogin(e) {
    e.preventDefault();
    hideFeedback("authFeedback");
    const username = document.getElementById("loginUsername").value.trim();
    const password = document.getElementById("loginPassword").value;
    const header = makeBasicAuth(username, password);

    try {
        const detected = await detectRole(header);
        auth = { username, role: detected.role, header };
        if (auth.role === "Misafir") {
            await openGuestPortal(detected.needsProfile);
        } else {
            await openStaffPortal();
        }
        showToast(`Giriş başarılı: ${username} (${auth.role})`);
    } catch (err) {
        showFeedback("authFeedback", "error", err.message);
    }
}

async function handleRegister(e) {
    e.preventDefault();
    hideFeedback("authFeedback");
    const username = document.getElementById("regUsername").value.trim();
    const password = document.getElementById("regPassword").value;

    try {
        await apiFetch("/api/user-accounts/register", {
            method: "POST",
            body: JSON.stringify({ username, password })
        }, "");

        const header = makeBasicAuth(username, password);
        auth = { username, role: "Misafir", header };
        e.target.reset();
        await openGuestPortal(true);
        showToast("Hesap oluşturuldu. Profil bilgilerini tamamlayabilirsin.");
    } catch (err) {
        showFeedback("authFeedback", "error", err.message);
    }
}

function logout() {
    auth = null;
    document.getElementById("guestShell").hidden = true;
    document.getElementById("staffShell").hidden = true;
    document.getElementById("authScreen").hidden = false;
    document.getElementById("loginPassword").value = "";
    hideFeedback("authFeedback");
    showToast("Çıkış yapıldı.");
}

// =========================================================
// MİSAFİR PORTALI
// =========================================================
function switchGuestView(viewName) {
    document.querySelectorAll("[data-guest-view]").forEach(btn => {
        btn.classList.toggle("active", btn.dataset.guestView === viewName);
    });
    document.querySelectorAll("#guestShell .view").forEach(sec => {
        sec.classList.toggle("active", sec.id === `view-${viewName}`);
    });
    const meta = GUEST_VIEW_META[viewName];
    document.getElementById("guestPageTitle").textContent = meta.title;
    document.getElementById("guestPageSubtitle").textContent = meta.subtitle;
}

async function openGuestPortal(needsProfile = false) {
    document.getElementById("authScreen").hidden = true;
    document.getElementById("staffShell").hidden = true;
    document.getElementById("guestShell").hidden = false;
    document.getElementById("guestUserBadge").textContent = `${auth.username} (Misafir)`;
    document.getElementById("gProfileBanner").hidden = !needsProfile;

    await loadGuestData();
    if (needsProfile) {
        switchGuestView("guest-profile");
    } else {
        switchGuestView("guest-search");
        await searchGuestAvailableRooms();
    }
}

async function loadGuestData() {
    try {
        const [roomTypes, seasonalPrices, extraServices] = await Promise.all([
            apiFetch("/api/room-types"),
            apiFetch("/api/seasonal-prices"),
            apiFetch("/api/extra-services")
        ]);
        state.roomTypes = roomTypes || [];
        state.seasonalPrices = seasonalPrices || [];
        state.extraServices = extraServices || [];
    } catch (err) {
        showToast("Katalog yüklenemedi: " + err.message);
    }

    try {
        state.guestReservations = await apiFetch("/api/reservations/my") || [];
        document.getElementById("gProfileBanner").hidden = true;
    } catch (err) {
        state.guestReservations = [];
        document.getElementById("gProfileBanner").hidden = false;
    }

    renderGuestCatalog();
    renderGuestReservations();
}

async function searchGuestAvailableRooms() {
    const checkIn = document.getElementById("gCheckIn").value;
    const checkOut = document.getElementById("gCheckOut").value;
    const guestCount = Number(document.getElementById("gGuestCount").value);
    const infoEl = document.getElementById("gRoomCountInfo");
    const grid = document.getElementById("gRoomGrid");

    if (!checkIn || !checkOut || checkOut <= checkIn) {
        infoEl.textContent = "Çıkış tarihi, giriş tarihinden sonra olmalıdır.";
        grid.innerHTML = "";
        return;
    }

    try {
        const params = new URLSearchParams({ checkIn, checkOut, guestCount: String(guestCount) });
        const rooms = await apiFetch(`/api/reservations/available-rooms?${params}`);
        state.guestAvailableRooms = rooms || [];
        infoEl.textContent = `${checkIn} → ${checkOut} (${guestCount} kişi) için ${state.guestAvailableRooms.length} müsait oda bulundu.`;

        if (state.guestAvailableRooms.length === 0) {
            grid.innerHTML = `<p class="muted">Seçilen kriterlerde müsait oda bulunamadı.</p>`;
            return;
        }

        grid.innerHTML = state.guestAvailableRooms.map(room => {
            const type = getRoomType(room.roomTypeId);
            const priceText = type ? formatMoney(type.basePrice) : "—";
            return `
                <article class="room-card">
                    <div class="room-card-top">
                        <span class="room-no">Oda ${escapeHtml(room.roomNumber)}</span>
                        ${badgeHtml(room.status)}
                    </div>
                    <div class="room-type">${escapeHtml(type ? type.name : `Tip #${room.roomTypeId}`)}</div>
                    <div class="room-meta">
                        <span>Kat ${room.floor} • ${type ? `${type.capacity} Kişi` : ""}</span>
                        <strong>${priceText}/gece</strong>
                    </div>
                    <button type="button" class="btn btn-primary btn-sm" data-action="guest-book" data-room-id="${room.id}">
                        Rezerve Et
                    </button>
                </article>
            `;
        }).join("");
    } catch (err) {
        infoEl.textContent = err.message;
        grid.innerHTML = "";
    }
}

async function handleGuestBook(roomId) {
    const checkIn = document.getElementById("gCheckIn").value;
    const checkOut = document.getElementById("gCheckOut").value;
    const guestCount = Number(document.getElementById("gGuestCount").value);

    try {
        await apiFetch("/api/reservations", {
            method: "POST",
            body: JSON.stringify({
                guestCount,
                plannedCheckInDate: checkIn,
                plannedCheckOutDate: checkOut,
                guestId: null,
                roomId
            })
        });
        showToast("Rezervasyonun oluşturuldu!");
        await loadGuestData();
        await searchGuestAvailableRooms();
    } catch (err) {
        showToast("Hata: " + err.message);
        if (err.message.toLowerCase().includes("profile") || err.message.toLowerCase().includes("guest")) {
            document.getElementById("gProfileBanner").hidden = false;
            switchGuestView("guest-profile");
        }
    }
}

function renderGuestReservations() {
    const tbody = document.getElementById("gReservationsTableBody");
    if (state.guestReservations.length === 0) {
        tbody.innerHTML = `<tr><td colspan="7" class="muted">Rezervasyon kaydın bulunmuyor.</td></tr>`;
        return;
    }

    tbody.innerHTML = state.guestReservations.map(r => {
        const key = normKey(r.status);
        const closed = key === "iptal" || key === "tamamlandi";
        const actions = closed
            ? `<span class="muted small">—</span>`
            : `<div class="action-group">
                   <button type="button" class="btn btn-secondary btn-sm" data-action="g-edit-res" data-res-id="${r.id}">Düzenle</button>
                   <button type="button" class="btn btn-danger btn-sm" data-action="g-cancel-res" data-res-id="${r.id}">İptal</button>
               </div>`;
        return `
            <tr>
                <td>#${r.id}</td>
                <td>#${r.roomId}</td>
                <td>${r.guestCount}</td>
                <td>${escapeHtml(r.plannedCheckInDate)} → ${escapeHtml(r.plannedCheckOutDate)}</td>
                <td>${escapeHtml(r.createdAt || "—")}</td>
                <td>${badgeHtml(r.status)}</td>
                <td>${actions}</td>
            </tr>
        `;
    }).join("");
}

function renderGuestCatalog() {
    document.getElementById("gRoomTypesBody").innerHTML = state.roomTypes.map(t => `
        <tr>
            <td>#${t.id}</td>
            <td>${escapeHtml(t.name)}</td>
            <td>${t.capacity}</td>
            <td>${escapeHtml(t.description || "—")}</td>
            <td><strong>${formatMoney(t.basePrice)}</strong></td>
        </tr>
    `).join("") || `<tr><td colspan="5" class="muted">Kayıt yok.</td></tr>`;

    document.getElementById("gSeasonalPricesBody").innerHTML = state.seasonalPrices.map(sp => {
        const type = getRoomType(sp.roomTypeId);
        return `
            <tr>
                <td>${escapeHtml(type ? type.name : `#${sp.roomTypeId}`)}</td>
                <td>${escapeHtml(sp.startDate)} → ${escapeHtml(sp.endDate)}</td>
                <td><strong>${formatMoney(sp.nightlyRate)}</strong></td>
            </tr>
        `;
    }).join("") || `<tr><td colspan="3" class="muted">Kayıt yok.</td></tr>`;

    document.getElementById("gExtraServicesBody").innerHTML = state.extraServices.map(es => `
        <tr>
            <td>#${es.id}</td>
            <td>${escapeHtml(es.name)}</td>
            <td><strong>${formatMoney(es.unitPrice)}</strong></td>
        </tr>
    `).join("") || `<tr><td colspan="3" class="muted">Kayıt yok.</td></tr>`;
}

async function handleGuestEditReservation(e) {
    e.preventDefault();
    hideFeedback("gResFeedback");
    const id = Number(document.getElementById("gEditResId").value);
    const existing = state.guestReservations.find(r => r.id === id);
    const payload = {
        guestCount: Number(document.getElementById("gEditResGuestCount").value),
        plannedCheckInDate: document.getElementById("gEditResCheckIn").value,
        plannedCheckOutDate: document.getElementById("gEditResCheckOut").value,
        guestId: existing ? existing.guestId : null,
        roomId: Number(document.getElementById("gEditResRoomId").value)
    };

    try {
        await apiFetch(`/api/reservations/${id}`, {
            method: "PUT",
            body: JSON.stringify(payload)
        });
        document.getElementById("gEditResCard").hidden = true;
        showFeedback("gResFeedback", "success", `Rezervasyon #${id} güncellendi.`);
        await loadGuestData();
    } catch (err) {
        showFeedback("gResFeedback", "error", err.message);
    }
}

async function handleGuestCancelReservation(id) {
    hideFeedback("gResFeedback");
    try {
        await apiFetch(`/api/reservations/${id}/cancel`, { method: "PATCH" });
        showFeedback("gResFeedback", "success", `Rezervasyon #${id} iptal edildi.`);
        await loadGuestData();
    } catch (err) {
        showFeedback("gResFeedback", "error", err.message);
    }
}

async function handleGuestProfileSubmit(e) {
    e.preventDefault();
    hideFeedback("gProfileFeedback");
    const payload = {
        firstName: document.getElementById("gpFirstName").value.trim(),
        lastName: document.getElementById("gpLastName").value.trim(),
        identityNumber: document.getElementById("gpIdentity").value.trim(),
        phone: document.getElementById("gpPhone").value.trim(),
        email: document.getElementById("gpEmail").value.trim(),
        birthDate: document.getElementById("gpBirthDate").value
    };

    try {
        await apiFetch("/api/user-accounts/guest-profile", {
            method: "POST",
            body: JSON.stringify(payload)
        });
        document.getElementById("gProfileBanner").hidden = true;
        showFeedback("gProfileFeedback", "success", "Misafir profilin kaydedildi! Artık rezervasyon yapabilirsin.");
        showToast("Profil kaydedildi.");
        await loadGuestData();
    } catch (err) {
        showFeedback("gProfileFeedback", "error", err.message);
    }
}

// =========================================================
// PERSONEL / YÖNETİCİ / KAT GÖREVLİSİ PANELİ
// =========================================================
function isAdmin() { return auth && auth.role === "Yonetici"; }
function isFrontDesk() { return auth && (auth.role === "Resepsiyon" || auth.role === "Yonetici"); }
function isHousekeeping() { return auth && auth.role === "Kat Gorevlisi"; }

function applyRolePermissionsUI() {
    const canDesk = isFrontDesk();
    const admin = isAdmin();

    document.querySelector('[data-staff-view="reservations"]').hidden = !canDesk;
    document.querySelector('[data-staff-view="stays"]').hidden = !canDesk;
    document.querySelector('[data-staff-view="guests"]').hidden = !canDesk;
    document.querySelector('[data-staff-view="catalog"]').hidden = !canDesk;
    document.querySelector('[data-staff-view="logs"]').hidden = !admin;

    document.getElementById("typeFilter").hidden = !canDesk;
    document.getElementById("roomFormCard").hidden = !admin;
    document.getElementById("cleaningCreateCard").hidden = !canDesk;
    document.getElementById("employeeCreateWrap").hidden = !admin;
    document.getElementById("extraServiceCreateWrap").hidden = !admin;
    document.getElementById("seasonalCreateWrap").hidden = !admin;
}

function switchStaffView(viewName) {
    document.querySelectorAll("[data-staff-view]").forEach(btn => {
        btn.classList.toggle("active", btn.dataset.staffView === viewName);
    });
    document.querySelectorAll("#staffShell .view").forEach(sec => {
        sec.classList.toggle("active", sec.id === `view-${viewName}`);
    });
    const meta = STAFF_VIEW_META[viewName];
    document.getElementById("staffPageTitle").textContent = meta.title;
    document.getElementById("staffPageSubtitle").textContent = meta.subtitle;
}

async function openStaffPortal() {
    document.getElementById("authScreen").hidden = true;
    document.getElementById("guestShell").hidden = true;
    document.getElementById("staffShell").hidden = false;
    document.getElementById("staffUserBadge").textContent = `${auth.username} (${auth.role})`;
    applyRolePermissionsUI();
    switchStaffView(isHousekeeping() ? "cleaning" : "rooms");
    await refreshStaffData();
}

async function refreshStaffData() {
    try {
        const tasks = [
            apiFetch("/api/rooms").then(d => { state.rooms = d || []; }),
            apiFetch("/api/cleaning-records").then(d => { state.cleaningRecords = d || []; })
        ];

        if (isFrontDesk()) {
            tasks.push(
                apiFetch("/api/room-types").then(d => { state.roomTypes = d || []; }),
                apiFetch("/api/seasonal-prices").then(d => { state.seasonalPrices = d || []; }),
                apiFetch("/api/extra-services").then(d => { state.extraServices = d || []; }),
                apiFetch("/api/employees").then(d => { state.employees = d || []; }),
                apiFetch("/api/guests").then(d => { state.guests = d || []; }),
                apiFetch("/api/reservations").then(d => { state.reservations = d || []; }),
                apiFetch("/api/stays").then(d => { state.stays = d || []; }),
                apiFetch("/api/payments").then(d => { state.payments = d || []; }),
                apiFetch("/api/stay-service-usages").then(d => { state.serviceUsages = d || []; })
            );
        }

        if (isAdmin()) {
            tasks.push(apiFetch("/api/operation-logs").then(d => { state.logs = d || []; }));
        }

        await Promise.all(tasks);
        renderStaffAll();
    } catch (err) {
        showToast("Veriler yüklenirken hata: " + err.message);
    }
}

function renderStaffAll() {
    renderStaffKpis();
    populateStaffSelects();
    renderStaffRooms();
    renderCleaningRecords();
    if (isFrontDesk()) {
        renderStaffReservations();
        renderStaffStaysAndFinance();
        renderStaffGuests();
        renderStaffCatalog();
    }
    if (isAdmin()) {
        renderLogs();
    }
}

function renderStaffKpis() {
    const total = state.rooms.length;
    const bos = state.rooms.filter(r => normKey(r.status) === "bos").length;
    const dolu = state.rooms.filter(r => normKey(r.status) === "dolu").length;
    document.getElementById("kpiTotal").textContent = total;
    document.getElementById("kpiBos").textContent = bos;
    document.getElementById("kpiDolu").textContent = dolu;
    document.getElementById("kpiOther").textContent = total - bos - dolu;
}

function keepSelectValue(selectEl, html) {
    const prev = selectEl.value;
    selectEl.innerHTML = html;
    if (prev && Array.from(selectEl.options).some(o => o.value === prev)) {
        selectEl.value = prev;
    }
}

function populateStaffSelects() {
    if (!isFrontDesk()) return;

    const roomTypeOpts = state.roomTypes.map(t =>
        `<option value="${t.id}">${t.id} — ${escapeHtml(t.name)} (${t.capacity} kişi, ${formatMoney(t.basePrice)})</option>`
    ).join("");
    keepSelectValue(document.getElementById("typeFilter"), `<option value="ALL">Tüm Oda Tipleri</option>` + roomTypeOpts);
    keepSelectValue(document.getElementById("roomTypeSelect"), roomTypeOpts);
    keepSelectValue(document.getElementById("spRoomTypeSelect"), roomTypeOpts);

    const guestOpts = state.guests.map(g =>
        `<option value="${g.id}">#${g.id} — ${escapeHtml(g.firstName)} ${escapeHtml(g.lastName)} (${escapeHtml(g.identityNumber)})</option>`
    ).join("");
    keepSelectValue(document.getElementById("resGuestSelect"), guestOpts);

    const roomOpts = state.rooms.map(r => {
        const type = getRoomType(r.roomTypeId);
        return `<option value="${r.id}">Oda ${escapeHtml(r.roomNumber)} — ${escapeHtml(type ? type.name : `Tip #${r.roomTypeId}`)} [${escapeHtml(r.status)}]</option>`;
    }).join("");
    keepSelectValue(document.getElementById("resRoomSelect"), roomOpts);
    keepSelectValue(document.getElementById("cleanRoomSelect"), roomOpts);

    const empOpts = state.employees.map(e =>
        `<option value="${e.id}">#${e.id} — ${escapeHtml(e.firstName)} ${escapeHtml(e.lastName)} (${escapeHtml(e.jobTitle)})</option>`
    ).join("");
    keepSelectValue(document.getElementById("resActionEmployeeSelect"), empOpts);
    keepSelectValue(document.getElementById("coEmployeeSelect"), empOpts);
    keepSelectValue(document.getElementById("cleanEmployeeSelect"), empOpts);

    const activeStays = state.stays.filter(s => !s.actualCheckOut);
    const activeStayOpts = activeStays.length
        ? activeStays.map(s => {
            const res = getReservation(s.reservationId);
            const room = res ? getRoom(res.roomId) : null;
            return `<option value="${s.id}">Konaklama #${s.id} — Oda ${escapeHtml(room ? room.roomNumber : "-")}</option>`;
        }).join("")
        : `<option value="">Aktif konaklama yok</option>`;
    keepSelectValue(document.getElementById("coStaySelect"), activeStayOpts);

    const paidStayIds = new Set(state.payments.map(p => p.stayId));
    const allStayOpts = state.stays.length
        ? state.stays.map(s => {
            const res = getReservation(s.reservationId);
            const room = res ? getRoom(res.roomId) : null;
            const flag = paidStayIds.has(s.id) ? " [Ödendi]" : " [Ödenmedi]";
            return `<option value="${s.id}">Konaklama #${s.id} — Oda ${escapeHtml(room ? room.roomNumber : "-")}${flag}</option>`;
        }).join("")
        : `<option value="">Konaklama yok</option>`;
    keepSelectValue(document.getElementById("ssStaySelect"), allStayOpts);
    keepSelectValue(document.getElementById("payStaySelect"), allStayOpts);

    const srvOpts = state.extraServices.map(s =>
        `<option value="${s.id}">${escapeHtml(s.name)} (${formatMoney(s.unitPrice)})</option>`
    ).join("");
    keepSelectValue(document.getElementById("ssServiceSelect"), srvOpts);
}

function renderStaffRooms() {
    const q = document.getElementById("roomSearch").value.trim().toLowerCase();
    const status = document.getElementById("statusFilter").value;
    const typeId = document.getElementById("typeFilter").value;

    const filtered = state.rooms.filter(r => {
        if (q && !String(r.roomNumber).toLowerCase().includes(q)) return false;
        if (status !== "ALL" && normKey(r.status) !== normKey(status)) return false;
        if (isFrontDesk() && typeId !== "ALL" && r.roomTypeId !== Number(typeId)) return false;
        return true;
    });

    document.getElementById("roomCountInfo").textContent = `${filtered.length} oda listeleniyor`;
    const grid = document.getElementById("roomGrid");
    if (filtered.length === 0) {
        grid.innerHTML = `<p class="muted">Filtreye uyan oda bulunamadı.</p>`;
        return;
    }

    grid.innerHTML = filtered.map(room => {
        const type = isFrontDesk() ? getRoomType(room.roomTypeId) : null;
        const typeLabel = type ? type.name : `Oda Tipi #${room.roomTypeId}`;
        const priceLabel = type ? formatMoney(type.basePrice) : "";
        const adminBtns = isAdmin()
            ? `<div class="action-group">
                   <button type="button" class="btn btn-secondary btn-sm" data-action="edit-room" data-room-id="${room.id}">Düzenle</button>
                   <button type="button" class="btn btn-danger btn-sm" data-action="delete-room" data-room-id="${room.id}">Sil</button>
               </div>`
            : "";

        return `
            <article class="room-card">
                <div class="room-card-top">
                    <span class="room-no">Oda ${escapeHtml(room.roomNumber)}</span>
                    ${badgeHtml(room.status)}
                </div>
                <div class="room-type">${escapeHtml(typeLabel)}</div>
                <div class="room-meta">
                    <span>ID #${room.id} • Kat ${room.floor}</span>
                    <strong>${priceLabel}</strong>
                </div>
                ${adminBtns}
            </article>
        `;
    }).join("");
}

function renderStaffReservations() {
    const tbody = document.getElementById("reservationsTableBody");
    if (state.reservations.length === 0) {
        tbody.innerHTML = `<tr><td colspan="7" class="muted">Kayıtlı rezervasyon yok.</td></tr>`;
        return;
    }
    const stayByResId = new Set(state.stays.map(s => s.reservationId));

    tbody.innerHTML = state.reservations.map(r => {
        const guest = getGuest(r.guestId);
        const room = getRoom(r.roomId);
        const key = normKey(r.status);
        const closed = key === "iptal" || key === "tamamlandi";
        const hasStay = stayByResId.has(r.id);

        let buttons = "";
        if (!closed && !hasStay) {
            if (key !== "onaylandi") {
                buttons += `<button type="button" class="btn btn-success btn-sm" data-action="confirm-res" data-res-id="${r.id}">Onayla</button>`;
            }
            buttons += `<button type="button" class="btn btn-primary btn-sm" data-action="checkin-res" data-res-id="${r.id}">Check-In</button>`;
            buttons += `<button type="button" class="btn btn-secondary btn-sm" data-action="edit-res" data-res-id="${r.id}">Düzenle</button>`;
            buttons += `<button type="button" class="btn btn-danger btn-sm" data-action="cancel-res" data-res-id="${r.id}">İptal</button>`;
        } else {
            buttons = hasStay ? `<span class="muted small">Konaklama açıldı</span>` : `<span class="muted small">—</span>`;
        }

        return `
            <tr>
                <td>#${r.id}</td>
                <td>${escapeHtml(guest ? `${guest.firstName} ${guest.lastName}` : `#${r.guestId}`)}</td>
                <td>Oda ${escapeHtml(room ? room.roomNumber : `#${r.roomId}`)}</td>
                <td>${r.guestCount}</td>
                <td>${escapeHtml(r.plannedCheckInDate)} → ${escapeHtml(r.plannedCheckOutDate)}</td>
                <td>${badgeHtml(r.status)}</td>
                <td><div class="action-group">${buttons}</div></td>
            </tr>
        `;
    }).join("");
}

function renderStaffStaysAndFinance() {
    document.getElementById("staysTableBody").innerHTML = state.stays.map(s => {
        const res = getReservation(s.reservationId);
        const room = res ? getRoom(res.roomId) : null;
        const guest = res ? getGuest(res.guestId) : null;
        const badge = s.actualCheckOut ? badgeHtml("Tamamlandi") : badgeHtml("Aktif");
        return `
            <tr>
                <td>#${s.id}</td>
                <td>#${s.reservationId}</td>
                <td>${escapeHtml(room ? `Oda ${room.roomNumber}` : "-")}</td>
                <td>${escapeHtml(guest ? `${guest.firstName} ${guest.lastName}` : "-")}</td>
                <td>${escapeHtml(formatDateTime(s.actualCheckIn))}</td>
                <td>${escapeHtml(formatDateTime(s.actualCheckOut))}</td>
                <td>#${s.checkInEmployeeId} / ${s.checkOutEmployeeId ? `#${s.checkOutEmployeeId}` : "—"}</td>
                <td>${badge}</td>
            </tr>
        `;
    }).join("") || `<tr><td colspan="8" class="muted">Konaklama kaydı yok.</td></tr>`;

    document.getElementById("paymentsTableBody").innerHTML = state.payments.map(p => `
        <tr>
            <td>#${p.id}</td>
            <td>#${p.stayId}</td>
            <td><strong>${formatMoney(p.amount)}</strong></td>
            <td>${escapeHtml(p.paymentMethod)}</td>
            <td>${escapeHtml(p.paymentDate)}</td>
        </tr>
    `).join("") || `<tr><td colspan="5" class="muted">Ödeme kaydı yok.</td></tr>`;

    document.getElementById("serviceUsagesTableBody").innerHTML = state.serviceUsages.map(u => {
        const srv = getService(u.extraServiceId);
        return `
            <tr>
                <td>#${u.id}</td>
                <td>#${u.stayId}</td>
                <td>${escapeHtml(srv ? srv.name : `#${u.extraServiceId}`)}</td>
                <td>${u.quantity}</td>
                <td>${escapeHtml(u.serviceDate)}</td>
            </tr>
        `;
    }).join("") || `<tr><td colspan="5" class="muted">Ek hizmet kullanımı yok.</td></tr>`;
}

function renderCleaningRecords() {
    const canStartComplete = isHousekeeping() || isAdmin();
    const canCancel = isFrontDesk();

    document.getElementById("cleaningTableBody").innerHTML = state.cleaningRecords.map(c => {
        const room = getRoom(c.roomId);
        const key = normKey(c.status);
        const closed = key === "tamamlandi" || key === "iptal";
        let btns = "";
        if (!closed) {
            if (canStartComplete && key === "beklemede") {
                btns += `<button type="button" class="btn btn-primary btn-sm" data-action="clean-start" data-clean-id="${c.id}">Başlat</button>`;
            }
            if (canStartComplete) {
                btns += `<button type="button" class="btn btn-success btn-sm" data-action="clean-complete" data-clean-id="${c.id}">Tamamla</button>`;
            }
            if (canCancel) {
                btns += `<button type="button" class="btn btn-danger btn-sm" data-action="clean-cancel" data-clean-id="${c.id}">İptal</button>`;
            }
        }
        return `
            <tr>
                <td>#${c.id}</td>
                <td>Oda ${escapeHtml(room ? room.roomNumber : `#${c.roomId}`)}</td>
                <td>#${c.employeeId}</td>
                <td>${escapeHtml(c.cleaningDate)}</td>
                <td>${badgeHtml(c.status)}</td>
                <td><div class="action-group">${btns || '<span class="muted small">—</span>'}</div></td>
            </tr>
        `;
    }).join("") || `<tr><td colspan="6" class="muted">Temizlik kaydı yok.</td></tr>`;
}

function renderStaffGuests() {
    document.getElementById("guestsTableBody").innerHTML = state.guests.map(g => `
        <tr>
            <td>#${g.id}</td>
            <td>${escapeHtml(g.firstName)} ${escapeHtml(g.lastName)}</td>
            <td>${escapeHtml(g.identityNumber)}</td>
            <td>${escapeHtml(g.phone)}</td>
            <td>${escapeHtml(g.email)}</td>
            <td>${escapeHtml(g.birthDate)}</td>
            <td><button type="button" class="btn btn-secondary btn-sm" data-action="edit-guest" data-guest-id="${g.id}">Düzenle</button></td>
        </tr>
    `).join("") || `<tr><td colspan="7" class="muted">Misafir kaydı yok.</td></tr>`;
}

function renderStaffCatalog() {
    document.getElementById("employeesTableBody").innerHTML = state.employees.map(e => `
        <tr>
            <td>#${e.id}</td>
            <td>${escapeHtml(e.firstName)} ${escapeHtml(e.lastName)}</td>
            <td>${escapeHtml(e.jobTitle)}</td>
            <td>${escapeHtml(e.hireDate)}</td>
        </tr>
    `).join("") || `<tr><td colspan="4" class="muted">Personel yok.</td></tr>`;

    document.getElementById("extraServicesTableBody").innerHTML = state.extraServices.map(es => `
        <tr>
            <td>#${es.id}</td>
            <td>${escapeHtml(es.name)}</td>
            <td><strong>${formatMoney(es.unitPrice)}</strong></td>
        </tr>
    `).join("") || `<tr><td colspan="3" class="muted">Ek hizmet yok.</td></tr>`;

    document.getElementById("seasonalPricesTableBody").innerHTML = state.seasonalPrices.map(sp => {
        const type = getRoomType(sp.roomTypeId);
        return `
            <tr>
                <td>#${sp.id}</td>
                <td>${escapeHtml(type ? type.name : `#${sp.roomTypeId}`)}</td>
                <td>${escapeHtml(sp.startDate)} → ${escapeHtml(sp.endDate)}</td>
                <td><strong>${formatMoney(sp.nightlyRate)}</strong></td>
            </tr>
        `;
    }).join("") || `<tr><td colspan="4" class="muted">Sezon fiyatı yok.</td></tr>`;

    document.getElementById("roomTypesTableBody").innerHTML = state.roomTypes.map(t => `
        <tr>
            <td>#${t.id}</td>
            <td>${escapeHtml(t.name)}</td>
            <td>${t.capacity}</td>
            <td><strong>${formatMoney(t.basePrice)}</strong></td>
        </tr>
    `).join("") || `<tr><td colspan="4" class="muted">Oda tipi yok.</td></tr>`;
}

function renderLogs() {
    document.getElementById("logsTableBody").innerHTML = state.logs.map(l => `
        <tr>
            <td>#${l.id}</td>
            <td>${escapeHtml(formatDateTime(l.operationTime))}</td>
            <td><code>${escapeHtml(l.tableName)}</code></td>
            <td>#${l.recordId}</td>
            <td>${badgeHtml(l.operationType)}</td>
            <td class="log-json">${escapeHtml(l.oldData || "—")}</td>
            <td class="log-json">${escapeHtml(l.newData || "—")}</td>
        </tr>
    `).join("") || `<tr><td colspan="7" class="muted">İşlem logu yok.</td></tr>`;
}

// =========================================================
// FORM İŞLEYİCİLERİ (Personel / Yönetici)
// =========================================================
function resetRoomForm() {
    document.getElementById("roomEditId").value = "";
    document.getElementById("roomFormTitle").textContent = "Yeni Oda Ekle (Yönetici)";
    document.getElementById("roomCancelEditBtn").hidden = true;
    document.getElementById("roomForm").reset();
    document.getElementById("roomFloorInput").value = "1";
}

async function handleRoomSubmit(e) {
    e.preventDefault();
    hideFeedback("roomFeedback");
    const editId = document.getElementById("roomEditId").value;
    const payload = {
        roomNumber: document.getElementById("roomNumberInput").value.trim(),
        floor: Number(document.getElementById("roomFloorInput").value),
        status: document.getElementById("roomStatusInput").value,
        roomTypeId: Number(document.getElementById("roomTypeSelect").value)
    };

    try {
        if (editId) {
            await apiFetch(`/api/rooms/${editId}`, { method: "PUT", body: JSON.stringify(payload) });
            showFeedback("roomFeedback", "success", `Oda #${editId} güncellendi.`);
        } else {
            await apiFetch("/api/rooms", { method: "POST", body: JSON.stringify(payload) });
            showFeedback("roomFeedback", "success", `Oda ${payload.roomNumber} eklendi.`);
        }
        resetRoomForm();
        await refreshStaffData();
    } catch (err) {
        showFeedback("roomFeedback", "error", err.message);
    }
}

function resetResForm() {
    document.getElementById("resEditId").value = "";
    document.getElementById("resFormTitle").textContent = "Yeni Rezervasyon";
    document.getElementById("resCancelEditBtn").hidden = true;
    document.getElementById("resGuestCount").value = "1";
    document.getElementById("resCheckIn").value = todayStr(0);
    document.getElementById("resCheckOut").value = todayStr(2);
}

async function handleReservationSubmit(e) {
    e.preventDefault();
    hideFeedback("resFeedback");
    const editId = document.getElementById("resEditId").value;
    const payload = {
        guestCount: Number(document.getElementById("resGuestCount").value),
        plannedCheckInDate: document.getElementById("resCheckIn").value,
        plannedCheckOutDate: document.getElementById("resCheckOut").value,
        guestId: Number(document.getElementById("resGuestSelect").value),
        roomId: Number(document.getElementById("resRoomSelect").value)
    };

    try {
        if (editId) {
            await apiFetch(`/api/reservations/${editId}`, { method: "PUT", body: JSON.stringify(payload) });
            showFeedback("resFeedback", "success", `Rezervasyon #${editId} güncellendi.`);
        } else {
            await apiFetch("/api/reservations", { method: "POST", body: JSON.stringify(payload) });
            showFeedback("resFeedback", "success", "Rezervasyon oluşturuldu.");
        }
        resetResForm();
        await refreshStaffData();
    } catch (err) {
        showFeedback("resFeedback", "error", err.message);
    }
}

async function handleCheckoutSubmit(e) {
    e.preventDefault();
    hideFeedback("coFeedback");
    const stayId = Number(document.getElementById("coStaySelect").value);
    const employeeId = Number(document.getElementById("coEmployeeSelect").value);
    if (!stayId) {
        showFeedback("coFeedback", "error", "Aktif konaklama seçilmedi.");
        return;
    }

    try {
        await apiFetch(`/api/stays/${stayId}/check-out?employeeId=${employeeId}`, { method: "PATCH" });
        showFeedback("coFeedback", "success", `Konaklama #${stayId} için Check-Out tamamlandı.`);
        await refreshStaffData();
    } catch (err) {
        showFeedback("coFeedback", "error", err.message);
    }
}

async function handleStayServiceSubmit(e) {
    e.preventDefault();
    hideFeedback("ssFeedback");
    const stayId = Number(document.getElementById("ssStaySelect").value);
    const payload = {
        extraServiceId: Number(document.getElementById("ssServiceSelect").value),
        quantity: Number(document.getElementById("ssQuantity").value),
        serviceDate: document.getElementById("ssDate").value
    };
    if (!stayId) {
        showFeedback("ssFeedback", "error", "Konaklama seçilmedi.");
        return;
    }

    try {
        await apiFetch(`/api/stays/${stayId}/services`, { method: "POST", body: JSON.stringify(payload) });
        showFeedback("ssFeedback", "success", `Konaklama #${stayId} hesabına ek hizmet eklendi.`);
        await refreshStaffData();
    } catch (err) {
        showFeedback("ssFeedback", "error", err.message);
    }
}

async function handlePaymentSubmit(e) {
    e.preventDefault();
    hideFeedback("payFeedback");
    const stayId = Number(document.getElementById("payStaySelect").value);
    const paymentMethod = document.getElementById("payMethodInput").value.trim();
    if (!stayId) {
        showFeedback("payFeedback", "error", "Konaklama seçilmedi.");
        return;
    }

    try {
        const payment = await apiFetch(`/api/stays/${stayId}/payment`, {
            method: "POST",
            body: JSON.stringify({ paymentMethod })
        });
        showFeedback("payFeedback", "success", `Ödeme alındı: ${formatMoney(payment.amount)} (${payment.paymentMethod}).`);
        await refreshStaffData();
    } catch (err) {
        showFeedback("payFeedback", "error", err.message);
    }
}

async function handleCleaningCreate(e) {
    e.preventDefault();
    hideFeedback("cleanFeedback");
    const roomId = Number(document.getElementById("cleanRoomSelect").value);
    const employeeId = Number(document.getElementById("cleanEmployeeSelect").value);

    try {
        await apiFetch(`/api/rooms/${roomId}/cleaning-records?employeeId=${employeeId}`, { method: "POST" });
        showFeedback("cleanFeedback", "success", "Temizlik görevi oluşturuldu.");
        await refreshStaffData();
    } catch (err) {
        showFeedback("cleanFeedback", "error", err.message);
    }
}

function resetGuestForm() {
    document.getElementById("guestEditId").value = "";
    document.getElementById("guestFormTitle").textContent = "Yeni Misafir Ekle";
    document.getElementById("guestCancelEditBtn").hidden = true;
    document.getElementById("guestForm").reset();
}

async function handleGuestSubmit(e) {
    e.preventDefault();
    hideFeedback("guestFeedback");
    const editId = document.getElementById("guestEditId").value;
    const payload = {
        firstName: document.getElementById("gfFirstName").value.trim(),
        lastName: document.getElementById("gfLastName").value.trim(),
        identityNumber: document.getElementById("gfIdentity").value.trim(),
        phone: document.getElementById("gfPhone").value.trim(),
        email: document.getElementById("gfEmail").value.trim(),
        birthDate: document.getElementById("gfBirthDate").value
    };

    try {
        if (editId) {
            await apiFetch(`/api/guests/${editId}`, { method: "PUT", body: JSON.stringify(payload) });
            showFeedback("guestFeedback", "success", `Misafir #${editId} güncellendi.`);
        } else {
            await apiFetch("/api/guests", { method: "POST", body: JSON.stringify(payload) });
            showFeedback("guestFeedback", "success", "Yeni misafir eklendi.");
        }
        resetGuestForm();
        await refreshStaffData();
    } catch (err) {
        showFeedback("guestFeedback", "error", err.message);
    }
}

async function handleEmployeeSubmit(e) {
    e.preventDefault();
    hideFeedback("empFeedback");
    const payload = {
        firstName: document.getElementById("empFirstName").value.trim(),
        lastName: document.getElementById("empLastName").value.trim(),
        jobTitle: document.getElementById("empJobTitle").value.trim(),
        hireDate: document.getElementById("empHireDate").value
    };
    try {
        await apiFetch("/api/employees", { method: "POST", body: JSON.stringify(payload) });
        showFeedback("empFeedback", "success", "Personel eklendi.");
        e.target.reset();
        document.getElementById("empHireDate").value = todayStr(0);
        await refreshStaffData();
    } catch (err) {
        showFeedback("empFeedback", "error", err.message);
    }
}

async function handleExtraServiceSubmit(e) {
    e.preventDefault();
    hideFeedback("esFeedback");
    const payload = {
        name: document.getElementById("esName").value.trim(),
        unitPrice: Number(document.getElementById("esPrice").value)
    };
    try {
        await apiFetch("/api/extra-services", { method: "POST", body: JSON.stringify(payload) });
        showFeedback("esFeedback", "success", "Ek hizmet eklendi.");
        e.target.reset();
        await refreshStaffData();
    } catch (err) {
        showFeedback("esFeedback", "error", err.message);
    }
}

async function handleSeasonalSubmit(e) {
    e.preventDefault();
    hideFeedback("spFeedback");
    const payload = {
        roomTypeId: Number(document.getElementById("spRoomTypeSelect").value),
        nightlyRate: Number(document.getElementById("spRate").value),
        startDate: document.getElementById("spStartDate").value,
        endDate: document.getElementById("spEndDate").value
    };
    try {
        await apiFetch("/api/seasonal-prices", { method: "POST", body: JSON.stringify(payload) });
        showFeedback("spFeedback", "success", "Sezon fiyatı eklendi.");
        await refreshStaffData();
    } catch (err) {
        showFeedback("spFeedback", "error", err.message);
    }
}

// =========================================================
// OLAY DİNLEYİCİLERİ VE BAŞLATMA
// =========================================================
function bindEvents() {
    // Auth tabs & forms
    document.querySelectorAll(".auth-tab").forEach(tab => {
        tab.addEventListener("click", () => {
            document.querySelectorAll(".auth-tab").forEach(t => t.classList.toggle("active", t === tab));
            const isLogin = tab.dataset.authTab === "login";
            document.getElementById("loginForm").hidden = !isLogin;
            document.getElementById("registerForm").hidden = isLogin;
            hideFeedback("authFeedback");
        });
    });
    document.getElementById("loginForm").addEventListener("submit", handleLogin);
    document.getElementById("registerForm").addEventListener("submit", handleRegister);
    document.getElementById("guestLogoutBtn").addEventListener("click", logout);
    document.getElementById("staffLogoutBtn").addEventListener("click", logout);

    // Guest navigation & actions
    document.querySelectorAll("[data-guest-view]").forEach(btn => {
        btn.addEventListener("click", () => switchGuestView(btn.dataset.guestView));
    });
    document.getElementById("gSearchBtn").addEventListener("click", searchGuestAvailableRooms);
    document.getElementById("gRoomGrid").addEventListener("click", e => {
        const btn = e.target.closest("button[data-action='guest-book']");
        if (btn) handleGuestBook(Number(btn.dataset.roomId));
    });
    document.getElementById("gReservationsTableBody").addEventListener("click", e => {
        const btn = e.target.closest("button[data-action]");
        if (!btn) return;
        const id = Number(btn.dataset.resId);
        if (btn.dataset.action === "g-cancel-res") {
            handleGuestCancelReservation(id);
        } else if (btn.dataset.action === "g-edit-res") {
            const r = state.guestReservations.find(x => x.id === id);
            if (!r) return;
            document.getElementById("gEditResId").value = r.id;
            document.getElementById("gEditResRoomId").value = r.roomId;
            document.getElementById("gEditResGuestCount").value = r.guestCount;
            document.getElementById("gEditResCheckIn").value = r.plannedCheckInDate;
            document.getElementById("gEditResCheckOut").value = r.plannedCheckOutDate;
            document.getElementById("gEditResCard").hidden = false;
        }
    });
    document.getElementById("gEditResForm").addEventListener("submit", handleGuestEditReservation);
    document.getElementById("gCancelEditResBtn").addEventListener("click", () => {
        document.getElementById("gEditResCard").hidden = true;
    });
    document.getElementById("gProfileForm").addEventListener("submit", handleGuestProfileSubmit);

    // Staff navigation & filters
    document.querySelectorAll("[data-staff-view]").forEach(btn => {
        btn.addEventListener("click", () => switchStaffView(btn.dataset.staffView));
    });
    document.getElementById("roomSearch").addEventListener("input", renderStaffRooms);
    document.getElementById("statusFilter").addEventListener("change", renderStaffRooms);
    document.getElementById("typeFilter").addEventListener("change", renderStaffRooms);

    // Room actions
    document.getElementById("roomForm").addEventListener("submit", handleRoomSubmit);
    document.getElementById("roomCancelEditBtn").addEventListener("click", resetRoomForm);
    document.getElementById("roomGrid").addEventListener("click", async e => {
        const btn = e.target.closest("button[data-action]");
        if (!btn) return;
        const roomId = Number(btn.dataset.roomId);
        if (btn.dataset.action === "edit-room") {
            const r = getRoom(roomId);
            if (!r) return;
            document.getElementById("roomEditId").value = r.id;
            document.getElementById("roomNumberInput").value = r.roomNumber;
            document.getElementById("roomFloorInput").value = r.floor;
            document.getElementById("roomStatusInput").value = r.status;
            document.getElementById("roomTypeSelect").value = r.roomTypeId;
            document.getElementById("roomFormTitle").textContent = `Oda Düzenle (#${r.id})`;
            document.getElementById("roomCancelEditBtn").hidden = false;
            window.scrollTo({ top: 0, behavior: "smooth" });
        } else if (btn.dataset.action === "delete-room") {
            if (!confirm(`Oda #${roomId} silinsin mi?`)) return;
            try {
                await apiFetch(`/api/rooms/${roomId}`, { method: "DELETE" });
                showToast(`Oda #${roomId} silindi.`);
                await refreshStaffData();
            } catch (err) {
                showToast("Silinemedi: " + err.message);
            }
        }
    });

    // Reservation actions
    document.getElementById("reservationForm").addEventListener("submit", handleReservationSubmit);
    document.getElementById("resCancelEditBtn").addEventListener("click", resetResForm);
    document.getElementById("reservationsTableBody").addEventListener("click", async e => {
        const btn = e.target.closest("button[data-action]");
        if (!btn) return;
        const resId = Number(btn.dataset.resId);
        try {
            if (btn.dataset.action === "confirm-res") {
                await apiFetch(`/api/reservations/${resId}/confirm`, { method: "PATCH" });
                showToast(`Rezervasyon #${resId} onaylandı.`);
                await refreshStaffData();
            } else if (btn.dataset.action === "cancel-res") {
                await apiFetch(`/api/reservations/${resId}/cancel`, { method: "PATCH" });
                showToast(`Rezervasyon #${resId} iptal edildi.`);
                await refreshStaffData();
            } else if (btn.dataset.action === "checkin-res") {
                const empId = Number(document.getElementById("resActionEmployeeSelect").value);
                if (!empId) return showToast("Check-In için personel seç.");
                await apiFetch(`/api/stays/${resId}/check-in?employeeId=${empId}`, { method: "POST" });
                showToast(`Check-In tamamlandı (Rezervasyon #${resId}).`);
                await refreshStaffData();
            } else if (btn.dataset.action === "edit-res") {
                const r = getReservation(resId);
                if (!r) return;
                document.getElementById("resEditId").value = r.id;
                document.getElementById("resGuestSelect").value = r.guestId;
                document.getElementById("resRoomSelect").value = r.roomId;
                document.getElementById("resGuestCount").value = r.guestCount;
                document.getElementById("resCheckIn").value = r.plannedCheckInDate;
                document.getElementById("resCheckOut").value = r.plannedCheckOutDate;
                document.getElementById("resFormTitle").textContent = `Rezervasyon Düzenle (#${r.id})`;
                document.getElementById("resCancelEditBtn").hidden = false;
            }
        } catch (err) {
            showFeedback("resFeedback", "error", err.message);
            showToast(err.message);
        }
    });

    // Stays, Services, Payment
    document.getElementById("checkoutForm").addEventListener("submit", handleCheckoutSubmit);
    document.getElementById("stayServiceForm").addEventListener("submit", handleStayServiceSubmit);
    document.getElementById("paymentForm").addEventListener("submit", handlePaymentSubmit);

    // Cleaning actions
    document.getElementById("cleaningForm").addEventListener("submit", handleCleaningCreate);
    document.getElementById("cleaningTableBody").addEventListener("click", async e => {
        const btn = e.target.closest("button[data-action]");
        if (!btn) return;
        const id = Number(btn.dataset.cleanId);
        let endpoint = "";
        if (btn.dataset.action === "clean-start") endpoint = `/api/cleaning-records/${id}/start`;
        if (btn.dataset.action === "clean-complete") endpoint = `/api/cleaning-records/${id}/complete`;
        if (btn.dataset.action === "clean-cancel") endpoint = `/api/cleaning-records/${id}/cancel`;
        if (!endpoint) return;

        try {
            await apiFetch(endpoint, { method: "PATCH" });
            showToast(`Temizlik kaydı #${id} güncellendi.`);
            await refreshStaffData();
        } catch (err) {
            showToast(err.message);
        }
    });

    // Guests
    document.getElementById("guestForm").addEventListener("submit", handleGuestSubmit);
    document.getElementById("guestCancelEditBtn").addEventListener("click", resetGuestForm);
    document.getElementById("guestsTableBody").addEventListener("click", e => {
        const btn = e.target.closest("button[data-action='edit-guest']");
        if (!btn) return;
        const g = getGuest(Number(btn.dataset.guestId));
        if (!g) return;
        document.getElementById("guestEditId").value = g.id;
        document.getElementById("gfFirstName").value = g.firstName;
        document.getElementById("gfLastName").value = g.lastName;
        document.getElementById("gfIdentity").value = g.identityNumber;
        document.getElementById("gfPhone").value = g.phone;
        document.getElementById("gfEmail").value = g.email;
        document.getElementById("gfBirthDate").value = g.birthDate;
        document.getElementById("guestFormTitle").textContent = `Misafir Düzenle (#${g.id})`;
        document.getElementById("guestCancelEditBtn").hidden = false;
    });

    // Admin catalog forms & logs
    document.getElementById("employeeForm").addEventListener("submit", handleEmployeeSubmit);
    document.getElementById("extraServiceForm").addEventListener("submit", handleExtraServiceSubmit);
    document.getElementById("seasonalForm").addEventListener("submit", handleSeasonalSubmit);
    document.getElementById("refreshLogsBtn").addEventListener("click", async () => {
        try {
            state.logs = await apiFetch("/api/operation-logs") || [];
            renderLogs();
            showToast("Loglar yenilendi.");
        } catch (err) {
            showToast(err.message);
        }
    });
}

function init() {
    const today = todayStr(0);
    const twoDays = todayStr(2);

    ["gCheckIn", "gCheckOut", "gEditResCheckIn", "gEditResCheckOut", "resCheckIn", "resCheckOut"].forEach(id => {
        document.getElementById(id).min = today;
    });
    ["gpBirthDate", "gfBirthDate", "ssDate", "empHireDate"].forEach(id => {
        document.getElementById(id).max = today;
    });

    document.getElementById("gCheckIn").value = today;
    document.getElementById("gCheckOut").value = twoDays;
    document.getElementById("resCheckIn").value = today;
    document.getElementById("resCheckOut").value = twoDays;
    document.getElementById("ssDate").value = today;
    document.getElementById("empHireDate").value = today;
    document.getElementById("spStartDate").value = today;
    document.getElementById("spEndDate").value = todayStr(30);

    bindEvents();
}

init();