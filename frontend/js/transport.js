/**
 * transport.js
 * ─────────────────────────────────────────────────────────────────────────────
 * Transport abstraction layer — leaderboard.js calls only these two functions:
 *   Transport.onLeaderboardUpdate(callback)
 *   Transport.start()
 *   Transport.stop()
 *
 * Switch between modes by changing TRANSPORT_MODE:
 *   'polling'   → safe 8-second interval polling (no extra dependencies)
 *   'websocket' → true real-time via Flask-SocketIO (requires socket.io.js)
 *
 * To migrate polling → WebSocket: change one line below. Nothing else changes.
 * ─────────────────────────────────────────────────────────────────────────────
 */

const TRANSPORT_MODE = 'polling'; // change to 'websocket' when ready

const Transport = (() => {

    // ── Shared state ──────────────────────────────────────────────────────────
    let _leaderboardCallback = null;
    let _resultCallback      = null;

    function onLeaderboardUpdate(cb) { _leaderboardCallback = cb; }
    function onResultReady(cb)       { _resultCallback      = cb; }

    // ── Polling implementation ─────────────────────────────────────────────
    const Polling = (() => {
        let _interval      = null;
        let _lastTimestamp = 0;
        const INTERVAL_MS  = 8000; // 8 s — fast enough to feel live

        async function _poll() {
            try {
                const res  = await fetch(`/api/leaderboard?since=${_lastTimestamp}`);
                if (!res.ok) return;
                const json = await res.json();
                if (json.changed) {
                    _lastTimestamp = json.timestamp;
                    _leaderboardCallback && _leaderboardCallback(json.data);
                }
            } catch (err) {
                console.warn('[Transport/polling] poll failed:', err);
            }
        }

        function start() {
            _poll(); // immediate first call so page isn't blank
            _interval = setInterval(_poll, INTERVAL_MS);
        }

        function stop() {
            clearInterval(_interval);
            _interval = null;
        }

        return { start, stop };
    })();

    // ── WebSocket implementation ───────────────────────────────────────────
    const WebSocketTransport = (() => {
        let _socket = null;

        function start() {
            // Requires <script src="https://cdnjs.cloudflare.com/ajax/libs/socket.io/4.7.2/socket.io.min.js"></script>
            if (typeof io === 'undefined') {
                console.error('[Transport/websocket] socket.io not loaded. Add the CDN script tag.');
                return;
            }

            _socket = io({ transports: ['websocket', 'polling'] });

            _socket.on('connect', () => {
                console.log('[Transport/websocket] connected, id:', _socket.id);
                _socket.emit('join_leaderboard');
                _socket.emit('join_user_room');
            });

            _socket.on('connect_error', (err) => {
                console.warn('[Transport/websocket] connection error:', err.message);
            });

            _socket.on('leaderboard_update', (data) => {
                _leaderboardCallback && _leaderboardCallback(data);
            });

            _socket.on('result_ready', (result) => {
                _resultCallback && _resultCallback(result);
            });

            _socket.on('disconnect', (reason) => {
                console.log('[Transport/websocket] disconnected:', reason);
            });
        }

        function stop() {
            _socket && _socket.disconnect();
            _socket = null;
        }

        return { start, stop };
    })();

    // ── Public API — delegates to whichever implementation is active ──────
    function start() {
        TRANSPORT_MODE === 'websocket'
            ? WebSocketTransport.start()
            : Polling.start();
    }

    function stop() {
        TRANSPORT_MODE === 'websocket'
            ? WebSocketTransport.stop()
            : Polling.stop();
    }

    return { onLeaderboardUpdate, onResultReady, start, stop };

})();