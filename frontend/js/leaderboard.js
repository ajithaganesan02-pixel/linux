/**
 * leaderboard.js
 * ─────────────────────────────────────────────────────────────────────────────
 * Renders the leaderboard table using data pushed by transport.js.
 * Works identically whether the transport is polling or WebSocket.
 *
 * Requires in your HTML:
 *   <script>const CURRENT_USER_ID = {{ session.user_id | tojson }};</script>
 *   <script src="/static/js/transport.js"></script>
 *   <script src="/static/js/leaderboard.js"></script>
 *
 * Required HTML elements:
 *   #leaderboard-body   — <tbody> inside your leaderboard table
 *   #my-rank-banner     — element shown when user is outside top 10
 *   #leaderboard-status — small status text (e.g. "Last updated 3s ago")
 * ─────────────────────────────────────────────────────────────────────────────
 */

// previousRanks: tracks rank positions from the last update so we can show ↑↓
const previousRanks  = {};
let   lastUpdateTime = null;

// ── Bootstrap ─────────────────────────────────────────────────────────────────

document.addEventListener('DOMContentLoaded', () => {

    // Listen for leaderboard data from either transport
    Transport.onLeaderboardUpdate((data) => {
        if (!data) return;
        renderLeaderboard(data.top10 || []);
        renderUserOwnRank(data.user_row || null);
        updateStatusLine();
    });

    // Listen for personal result notifications (WebSocket mode)
    Transport.onResultReady((result) => {
        showResultToast(result);
    });

    Transport.start();

    // Tick the "last updated X s ago" counter every second
    setInterval(updateStatusLine, 1000);
});

// ── Rendering ─────────────────────────────────────────────────────────────────

function renderLeaderboard(rows) {
    const tbody = document.getElementById('leaderboard-body');
    if (!tbody) return;

    if (!rows || rows.length === 0) {
        tbody.innerHTML = '<tr><td colspan="4" style="text-align:center;color:#999;">No data yet</td></tr>';
        return;
    }

    lastUpdateTime = Date.now();
    tbody.innerHTML = '';

    rows.forEach((row) => {
        const prev  = previousRanks[row.user_id];
        const delta = (prev === undefined) ? null : (prev - row.rank_position);  // positive = moved up
        const arrow = delta === null  ? '' :
                      delta > 0       ? `<span class="rank-up">↑${delta}</span>` :
                      delta < 0       ? `<span class="rank-down">↓${Math.abs(delta)}</span>` :
                                        '<span class="rank-same">—</span>';

        const isMe = (typeof CURRENT_USER_ID !== 'undefined') && (row.user_id === CURRENT_USER_ID);
        const tr   = document.createElement('tr');
        if (isMe) tr.classList.add('highlight-me');

        tr.innerHTML = `
            <td class="rank-cell">#${row.rank_position} ${arrow}</td>
            <td class="username-cell">${escapeHtml(row.username)}${isMe ? ' <span class="you-badge">You</span>' : ''}</td>
            <td class="xp-cell">${row.total_xp.toLocaleString()} XP</td>
            <td class="streak-cell">${row.current_streak > 0 ? '🔥 ' + row.current_streak : '—'}</td>
        `;
        tbody.appendChild(tr);

        // Save current rank so next update can compute the arrow
        previousRanks[row.user_id] = row.rank_position;
    });
}

function renderUserOwnRank(row) {
    const banner = document.getElementById('my-rank-banner');
    if (!banner) return;

    if (!row) {
        banner.style.display = 'none';
        return;
    }

    banner.style.display = 'block';
    banner.innerHTML = `
        📍 Your rank: <strong>#${row.rank_position}</strong>
        &nbsp;|&nbsp; XP: <strong>${row.total_xp.toLocaleString()}</strong>
        &nbsp;|&nbsp; Streak: <strong>${row.current_streak}</strong>
    `;
}

function updateStatusLine() {
    const el = document.getElementById('leaderboard-status');
    if (!el || !lastUpdateTime) return;
    const seconds = Math.floor((Date.now() - lastUpdateTime) / 1000);
    el.textContent = seconds < 5 ? 'Just updated' : `Updated ${seconds}s ago`;
}

// ── Result toast (shown after quiz submission in WebSocket mode) ──────────────

function showResultToast(result) {
    const existing = document.getElementById('result-toast');
    if (existing) existing.remove();

    const rankArrow = result.rank_change > 0 ? `↑${result.rank_change}`  :
                      result.rank_change < 0 ? `↓${Math.abs(result.rank_change)}` : '—';
    const badgeHtml = (result.new_badges || [])
        .map(b => `<span class="badge-pill">${b}</span>`)
        .join('');

    const toast = document.createElement('div');
    toast.id = 'result-toast';
    toast.innerHTML = `
        <div class="toast-title">Quiz Complete!</div>
        <div class="toast-row">Score: <strong>${result.score}/${result.total}</strong> (${result.percentage}%)</div>
        <div class="toast-row">XP earned: <strong>+${result.xp_earned}</strong></div>
        <div class="toast-row">Rank: <strong>#${result.new_rank}</strong> ${rankArrow}</div>
        ${badgeHtml ? `<div class="toast-badges">${badgeHtml}</div>` : ''}
        <button onclick="this.parentElement.remove()">✕</button>
    `;
    document.body.appendChild(toast);

    // Auto-dismiss after 8 seconds
    setTimeout(() => { toast && toast.remove(); }, 8000);
}

// ── Utility ───────────────────────────────────────────────────────────────────

function escapeHtml(str) {
    const d = document.createElement('div');
    d.textContent = str;
    return d.innerHTML;
}