<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no, viewport-fit=cover">
    <title id="pageDocumentTitle">DuyAh VNX • VIP Script & APK Store</title>
    <link id="dynamicFavicon" rel="icon" type="image/jpeg" href="https://i.ibb.co/vvqb2ZNJ/images-1.jpg">
    <script src="https://www.gstatic.com/firebasejs/9.17.1/firebase-app-compat.js"></script>
    <script src="https://www.gstatic.com/firebasejs/9.17.1/firebase-database-compat.js"></script>
    <link href="https://fonts.googleapis.com/css2?family=Be+Vietnam+Pro:wght@400;600;700;800;900&family=Caveat:wght@700&family=JetBrains+Mono:wght@600;800&family=Nunito:wght@500;700;800;900&family=Orbitron:wght@600;800;900&family=Pacifico&family=Playfair+Display:wght@700;800;900&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        :root {
            --bg-deep: #060311;
            --card-r: 16;
            --card-g: 11;
            --card-b: 34;
            --card-alpha: 0.42;
            --input-r: 11;
            --input-g: 7;
            --input-b: 28;
            --input-alpha: 0.48;
            --bg-card: rgba(var(--card-r), var(--card-g), var(--card-b), var(--card-alpha));
            --bg-input: rgba(var(--input-r), var(--input-g), var(--input-b), var(--input-alpha));
            --border-glow: rgba(249, 83, 198, 0.38);
            --border-cyan: rgba(0, 242, 254, 0.38);
            --text-main: #ffffff;
            --text-sub: #e2d9ff;
            --text-heading: #ffffff;
            --text-tab: #ffffff;
            --sunset-gold: #ffbe0b;
            --cyber-magenta: #f953c6;
            --cyber-cyan: #00f2fe;
            --neon-mint: #00f5a0;
            --danger: #ff3b6b;
            --grad-primary: linear-gradient(135deg, #ff5e7e 0%, #c850c0 50%, #4158d0 100%);
            --grad-rgb: linear-gradient(90deg, #ff3b6b, #ffbe0b, #00f5a0, #00f2fe, #a855f7, #ff3b6b);
            --grad-gold: linear-gradient(135deg, #ffbe0b 0%, #ff6a3d 100%);
            --grad-mint: linear-gradient(135deg, #00f5a0 0%, #00d9f5 100%);
            --grad-cyan: linear-gradient(135deg, #00f2fe 0%, #4facfe 100%);
            --safe-bottom: env(safe-area-inset-bottom, 0px);
            --font-heading: 'Be Vietnam Pro', sans-serif;
            --font-marquee: 'Be Vietnam Pro', sans-serif;
            --font-body: 'Be Vietnam Pro', sans-serif;
            --glass-blur: 14px;
            --card-radius: 24px;
        }

        *, *::before, *::after {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: var(--font-body);
            -webkit-tap-highlight-color: transparent;
        }

        h1, h2, h3, .section-heading, .brand-title, .apk-title {
            font-family: var(--font-heading);
        }

        .mono { font-family: 'JetBrains Mono', monospace; word-break: break-all; }

        html, body {
            width: 100%;
            max-width: 100vw;
            overflow-x: hidden;
            background: var(--bg-deep);
            color: var(--text-main);
            min-height: 100vh;
        }

        body, .glass-card, .apk-card, .task-card, .device-row, .hero-stat-pill, .meta-box, .stat-tile, .footer-copy {
            text-shadow: 0 1px 6px rgba(0, 0, 0, 0.78);
        }

        body.view-wallpaper-mode .wrapper,
        body.view-wallpaper-mode .marquee-bar,
        body.view-wallpaper-mode .mobile-bottom-nav {
            opacity: 0;
            pointer-events: none;
            transition: opacity 0.25s ease;
        }

        .footer-admin-trigger {
            background: rgba(255, 190, 11, 0.14);
            border: 1px solid rgba(255, 190, 11, 0.45);
            color: var(--sunset-gold);
            padding: 5px 11px;
            border-radius: 999px;
            font-size: 0.72rem;
            font-weight: 800;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 5px;
        }
        .maint-full-screen {
            display: none;
            position: fixed;
            inset: 0;
            z-index: 9990;
            background: radial-gradient(circle at 20% 20%, rgba(255, 59, 107, 0.22), transparent 45%),
                        radial-gradient(circle at 80% 80%, rgba(0, 242, 254, 0.18), transparent 45%),
                        #060311;
            backdrop-filter: blur(18px);
            align-items: center;
            justify-content: center;
            padding: 20px;
            text-align: center;
        }
        .maint-box-card {
            max-width: 460px;
            width: 100%;
            background: rgba(16, 11, 34, 0.88);
            border: 1px solid rgba(255, 59, 107, 0.55);
            border-radius: 24px;
            padding: 26px 22px;
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.75);
        }

        .marquee-content {
            font-family: var(--font-marquee);
        }
        body.no-border-fx .glass-card::before,
        body.no-border-fx .marquee-tag,
        body.no-border-fx .brand-avatar {
            display: none !important;
            animation: none !important;
        }
        body.no-particles-fx .ambient-particles-layer,
        body.no-particles-fx .bg-aurora,
        body.no-particles-fx .bg-grid {
            display: none !important;
        }

        .ambient-particles-layer {
            position: fixed;
            inset: 0;
            z-index: 0;
            pointer-events: none;
            overflow: hidden;
        }
        .fx-particle {
            position: absolute;
            bottom: -20px;
            border-radius: 50%;
            background: radial-gradient(circle, rgba(0, 242, 254, 0.75), rgba(249, 83, 198, 0.2));
            animation: floatUpParticle linear infinite;
        }
        @keyframes floatUpParticle {
            0% { transform: translateY(0) scale(0.8); opacity: 0; }
            15% { opacity: 0.75; }
            85% { opacity: 0.55; }
            100% { transform: translateY(-108vh) scale(1.15); opacity: 0; }
        }

        .wallpaper-eye-btn {
            position: fixed;
            bottom: calc(78px + var(--safe-bottom));
            right: 14px;
            z-index: 120;
            background: rgba(12, 8, 28, 0.82);
            backdrop-filter: blur(12px);
            border: 1px solid rgba(0, 242, 254, 0.5);
            color: #fff;
            padding: 9px 13px;
            border-radius: 999px;
            font-size: 0.74rem;
            font-weight: 800;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.6);
        }

        .global-media-bg {
            position: fixed; inset: 0; z-index: 0; pointer-events: none; overflow: hidden; display: none;
        }
        .global-media-bg img, .global-media-bg video {
            width: 100%; height: 100%; object-fit: cover; display: block;
        }
        .global-media-bg iframe {
            position: absolute; top: 50%; left: 50%; width: 177.78vh; min-width: 100vw;
            height: 56.25vw; min-height: 100vh; transform: translate(-50%, -50%); border: none; pointer-events: none;
        }
        .global-media-overlay {
            position: fixed; inset: 0; z-index: 0; pointer-events: none; background: rgba(6, 3, 17, 0.36); display: none;
        }
        .bg-aurora {
            position: fixed; inset: 0; z-index: 0; pointer-events: none;
            background:
                radial-gradient(circle at 12% 16%, rgba(255,59,107,0.22), transparent 42%),
                radial-gradient(circle at 88% 15%, rgba(0,242,254,0.22), transparent 45%),
                radial-gradient(circle at 50% 90%, rgba(0,245,160,0.18), transparent 52%);
            animation: rgbAuroraPulse 12s linear infinite;
        }
        @keyframes rgbAuroraPulse {
            0% { filter: hue-rotate(0deg); }
            100% { filter: hue-rotate(360deg); }
        }
        .bg-grid {
            position: fixed; inset: 0; z-index: 0; pointer-events: none;
            background-image: linear-gradient(rgba(255,255,255,0.03) 1px, transparent 1px),
                              linear-gradient(90deg, rgba(255,255,255,0.03) 1px, transparent 1px);
            background-size: 38px 38px;
        }

        .marquee-bar {
            position: sticky; top: 0; z-index: 40;
            background: rgba(14, 9, 32, 0.76);
            backdrop-filter: blur(var(--glass-blur)); border-bottom: 1px solid rgba(255,255,255,0.14);
            padding: 8px 12px; display: flex; align-items: center; gap: 10px; overflow: hidden;
        }
        .marquee-tag {
            background: var(--grad-rgb); background-size: 300% 300%; animation: rgbFlow 6s linear infinite;
            color: #070312; font-size: 0.68rem; font-weight: 900;
            padding: 3px 10px; border-radius: 999px; white-space: nowrap; flex-shrink: 0;
        }
        .marquee-track { flex: 1; overflow: hidden; white-space: nowrap; }
        .marquee-content {
            display: inline-block; font-size: 0.8rem; font-weight: 700; color: #ffffff;
            padding-left: 100%; animation: marqueeMove 24s linear infinite;
        }
        .marquee-bar:hover .marquee-content { animation-play-state: paused; }
        @keyframes marqueeMove { 0% { transform: translateX(0); } 100% { transform: translateX(-100%); } }
        @keyframes rgbFlow {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        
        /* Quick 3-Step Guide */
        .quick-guide-card {
            background: linear-gradient(135deg, rgba(16, 11, 34, 0.72) 0%, rgba(11, 7, 28, 0.85) 100%);
            border: 1px solid rgba(255, 190, 11, 0.35);
            border-radius: 18px;
            padding: 14px 16px;
            margin-bottom: 16px;
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.35);
        }
        .quick-guide-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 10px;
            cursor: pointer;
            user-select: none;
        }
        .quick-guide-steps {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 10px;
            margin-top: 12px;
        }
        .guide-step-item {
            background: rgba(255, 255, 255, 0.04);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 14px;
            padding: 11px 12px;
            display: flex;
            align-items: flex-start;
            gap: 10px;
        }
        .guide-step-num {
            width: 26px;
            height: 26px;
            border-radius: 8px;
            background: var(--grad-gold);
            color: #160900;
            font-weight: 900;
            font-size: 0.78rem;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
            text-shadow: none;
        }
        @media (max-width: 780px) {
            .quick-guide-steps {
                grid-template-columns: 1fr;
            }
        }

        /* Update Changelog Banner & Badge */
        .update-notice-banner {
            background: linear-gradient(135deg, rgba(0, 242, 254, 0.13) 0%, rgba(249, 83, 198, 0.12) 50%, rgba(255, 190, 11, 0.12) 100%);
            border: 1px solid rgba(0, 242, 254, 0.42);
            border-radius: 18px;
            padding: 13px 16px;
            margin-bottom: 16px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
            flex-wrap: wrap;
            box-shadow: 0 8px 26px rgba(0, 0, 0, 0.35);
        }
        .update-pulse-dot {
            width: 9px;
            height: 9px;
            border-radius: 50%;
            background: var(--neon-mint);
            box-shadow: 0 0 10px var(--neon-mint);
            display: inline-block;
            flex-shrink: 0;
            animation: pulseDot 1.6s infinite;
        }
        @keyframes pulseDot {
            0%, 100% { transform: scale(1); opacity: 1; }
            50% { transform: scale(1.35); opacity: 0.65; }
        }
        .update-changelog-body {
            background: rgba(6, 3, 17, 0.78);
            border: 1px solid rgba(0, 242, 254, 0.3);
            border-radius: 15px;
            padding: 14px 16px;
            margin: 12px 0;
            font-size: 0.84rem;
            line-height: 1.65;
            color: var(--text-main);
            white-space: pre-line;
            max-height: 46vh;
            overflow-y: auto;
        }

        .wrapper { position: relative; z-index: 2; width: 100%; max-width: 1220px; margin: 0 auto; padding: 14px 14px 96px; }
        .navbar {
            display: flex; justify-content: space-between; align-items: center; gap: 12px;
            background: var(--bg-card); backdrop-filter: blur(var(--glass-blur)); border: 1px solid var(--border-glow);
            border-radius: var(--card-radius); padding: 12px 16px; margin-bottom: 16px; box-shadow: 0 12px 38px rgba(0,0,0,0.45);
        }
        .brand { display: flex; align-items: center; gap: 12px; cursor: pointer; min-width: 0; }
        .brand-avatar {
            width: 46px; height: 46px; border-radius: 15px; padding: 2px;
            background: var(--grad-rgb); background-size: 300% 300%; animation: rgbFlow 6s linear infinite;
            position: relative; flex-shrink: 0;
        }
        .brand-avatar img { width: 100%; height: 100%; object-fit: cover; border-radius: 13px; display: block; }
        .online-dot { position: absolute; bottom: -2px; right: -2px; width: 12px; height: 12px; border-radius: 50%; background: var(--neon-mint); border: 2px solid var(--bg-deep); }
        .brand-title { font-size: 1.24rem; font-weight: 900; color: var(--text-heading); }
        .brand-sub { font-size: 0.67rem; color: var(--text-sub); font-weight: 700; text-transform: uppercase; }

        .verified-badge-wrap {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 22px;
            height: 22px;
            flex-shrink: 0;
            vertical-align: middle;
        }
        .verified-badge-wrap svg {
            width: 21px;
            height: 21px;
            display: block;
        }
        .badge-style-blue_star svg {
            filter: drop-shadow(0 2px 6px rgba(29, 155, 240, 0.58));
        }
        .badge-style-gold_star svg {
            filter: drop-shadow(0 2px 7px rgba(255, 190, 11, 0.65));
        }
        .badge-style-gold_crown {
            width: 23px;
            height: 22px;
            border-radius: 7px;
            background: linear-gradient(135deg, #ffd166 0%, #f59e0b 100%);
            color: #1b0f00;
            font-size: 0.72rem;
            box-shadow: 0 2px 8px rgba(245, 158, 11, 0.55);
        }
        .badge-style-cyan_shield {
            width: 22px;
            height: 22px;
            border-radius: 7px;
            background: linear-gradient(135deg, #00f2fe 0%, #0284c7 100%);
            color: #04131c;
            font-size: 0.72rem;
            box-shadow: 0 2px 8px rgba(0, 242, 254, 0.55);
        }
        .badge-style-purple_vip {
            width: 22px;
            height: 22px;
            border-radius: 7px;
            background: linear-gradient(135deg, #e879f9 0%, #8b5cf6 100%);
            color: #ffffff;
            font-size: 0.7rem;
            box-shadow: 0 2px 8px rgba(168, 85, 247, 0.55);
        }
        .badge-style-mint_check {
            width: 22px;
            height: 22px;
            border-radius: 999px;
            background: linear-gradient(135deg, #00f5a0 0%, #059669 100%);
            color: #041710;
            font-size: 0.72rem;
            box-shadow: 0 2px 8px rgba(0, 245, 160, 0.52);
        }

        .nav-tabs {
            position: relative;
            display: inline-flex;
            align-items: center;
            gap: 4px;
            padding: 5px;
            border-radius: 999px;
            background: rgba(255, 255, 255, 0.08);
            backdrop-filter: blur(24px) saturate(185%);
            -webkit-backdrop-filter: blur(24px) saturate(185%);
            border: 1px solid rgba(255, 255, 255, 0.24);
            box-shadow:
                inset 0 1px 1px rgba(255, 255, 255, 0.42),
                inset 0 -2px 6px rgba(0, 0, 0, 0.35),
                0 10px 28px rgba(0, 0, 0, 0.45);
            user-select: none;
            touch-action: pan-y;
        }
        .liquid-pill-indicator {
            position: absolute;
            top: 5px;
            left: 5px;
            height: calc(100% - 10px);
            width: 110px;
            border-radius: 999px;
            background: linear-gradient(135deg, rgba(255, 255, 255, 0.34) 0%, rgba(255, 255, 255, 0.12) 48%, rgba(0, 242, 254, 0.24) 100%);
            backdrop-filter: blur(14px) brightness(1.18);
            -webkit-backdrop-filter: blur(14px) brightness(1.18);
            border: 1px solid rgba(255, 255, 255, 0.55);
            box-shadow:
                inset 0 2px 3px rgba(255, 255, 255, 0.72),
                inset 0 -3px 8px rgba(0, 242, 254, 0.28),
                0 6px 18px rgba(0, 242, 254, 0.25);
            transition: transform 0.44s cubic-bezier(0.22, 1.32, 0.36, 1), width 0.38s cubic-bezier(0.22, 1.25, 0.36, 1);
            pointer-events: none;
            z-index: 1;
        }
        .liquid-pill-indicator.is-dragging {
            transition: none;
            transform-origin: center;
        }
        .nav-btn {
            position: relative;
            z-index: 2;
            background: transparent;
            border: none;
            color: var(--text-tab); opacity: 0.85;
            padding: 9px 14px;
            border-radius: 999px;
            font-size: 0.8rem;
            font-weight: 800;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            transition: color 0.22s ease, transform 0.18s ease;
            white-space: nowrap;
        }
        .nav-btn:hover { color: #ffffff; }
        .nav-btn.active {
            color: var(--text-tab);
            opacity: 1;
            text-shadow: 0 1px 8px rgba(0, 242, 254, 0.55);
        }
        .nav-badge-count {
            background: rgba(0, 0, 0, 0.42);
            border: 1px solid rgba(255, 255, 255, 0.28);
            padding: 1px 7px;
            border-radius: 999px;
            font-size: 0.67rem;
            font-family: 'JetBrains Mono', monospace;
            color: #fff;
        }
        .mobile-quick-actions { display: none; gap: 6px; align-items: center; }

        .mobile-bottom-nav {
            display: none;
            position: fixed;
            bottom: calc(10px + var(--safe-bottom));
            left: 10px;
            right: 10px;
            z-index: 95;
            background: rgba(18, 13, 38, 0.56);
            backdrop-filter: blur(26px) saturate(190%);
            -webkit-backdrop-filter: blur(26px) saturate(190%);
            border: 1px solid rgba(255, 255, 255, 0.26);
            border-radius: 999px;
            padding: 5px;
            box-shadow:
                inset 0 1.5px 1px rgba(255, 255, 255, 0.45),
                inset 0 -2px 8px rgba(0, 0, 0, 0.45),
                0 14px 36px rgba(0, 0, 0, 0.72);
            touch-action: none;
            user-select: none;
        }
        .bottom-nav-grid {
            position: relative;
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 2px;
            max-width: 600px;
            margin: 0 auto;
        }
        .mobile-liquid-pill {
            position: absolute;
            top: 0;
            left: 0;
            height: 100%;
            width: 25%;
            border-radius: 999px;
            background: linear-gradient(145deg, rgba(255, 255, 255, 0.36) 0%, rgba(255, 255, 255, 0.12) 50%, rgba(0, 242, 254, 0.28) 100%);
            backdrop-filter: blur(14px) brightness(1.2);
            -webkit-backdrop-filter: blur(14px) brightness(1.2);
            border: 1px solid rgba(255, 255, 255, 0.58);
            box-shadow:
                inset 0 2px 3px rgba(255, 255, 255, 0.78),
                inset 0 -3px 8px rgba(0, 242, 254, 0.32),
                0 6px 16px rgba(0, 242, 254, 0.28);
            transition: transform 0.42s cubic-bezier(0.22, 1.34, 0.36, 1), width 0.35s ease;
            pointer-events: none;
            z-index: 1;
        }
        .mobile-liquid-pill.is-dragging {
            transition: none;
        }
        .bnav-item {
            position: relative;
            z-index: 2;
            background: transparent;
            border: none;
            color: var(--text-tab); opacity: 0.82;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            gap: 2px;
            padding: 7px 2px;
            border-radius: 999px;
            cursor: pointer;
            transition: color 0.2s ease, transform 0.18s ease;
        }
        .bnav-item i { font-size: 1.05rem; transition: transform 0.22s cubic-bezier(0.22, 1.3, 0.36, 1); }
        .bnav-item span { font-size: 0.63rem; font-weight: 800; white-space: nowrap; }
        .bnav-badge {
            position: absolute;
            top: 2px;
            right: 14%;
            background: var(--cyber-magenta);
            color: #fff;
            font-size: 0.56rem;
            font-weight: 900;
            padding: 1px 5px;
            border-radius: 999px;
            font-family: 'JetBrains Mono', monospace;
        }
        .bnav-item.active { color: var(--text-tab); opacity: 1; }
        .bnav-item.active i { color: #ffffff; transform: scale(1.12); }

        .glass-card { background: var(--bg-card); backdrop-filter: blur(var(--glass-blur)); border: 1px solid var(--border-glow); border-radius: var(--card-radius); padding: 20px; margin-bottom: 18px; position: relative; overflow: hidden; }
        .glass-card::before { content: ''; position: absolute; top: 0; left: 0; right: 0; height: 3px; background: var(--grad-rgb); background-size: 300% 300%; animation: rgbFlow 7s linear infinite; }
        .section-heading { font-size: 1.32rem; font-weight: 900; margin-bottom: 6px; color: var(--text-heading); }
        .section-desc { color: var(--text-sub); font-size: 0.84rem; margin-bottom: 16px; line-height: 1.5; }

        .hero-status-bar { display: grid; grid-template-columns: repeat(auto-fit, minmax(145px, 1fr)); gap: 9px; margin-bottom: 16px; }
        .hero-stat-pill { background: var(--bg-input); border: 1px solid rgba(255,255,255,0.12); border-radius: 14px; padding: 10px 12px; display: flex; align-items: center; gap: 9px; }
        .hero-stat-icon { width: 32px; height: 32px; border-radius: 9px; display: flex; align-items: center; justify-content: center; background: rgba(255,255,255,0.08); flex-shrink: 0; }
        .hero-stat-lbl { font-size: 0.64rem; color: var(--text-sub); text-transform: uppercase; font-weight: 700; }
        .hero-stat-val { font-size: 0.78rem; font-weight: 800; color: var(--text-main); }

        .apk-toolbar { display: flex; justify-content: space-between; align-items: center; gap: 10px; flex-wrap: wrap; margin-bottom: 16px; }
        .apk-cats { display: flex; gap: 7px; overflow-x: auto; padding-bottom: 4px; scrollbar-width: none; }
        .apk-cats::-webkit-scrollbar { display: none; }
        .cat-chip { padding: 8px 13px; border-radius: 11px; font-size: 0.76rem; font-weight: 700; background: var(--bg-input); border: 1px solid rgba(255,255,255,0.14); color: var(--text-tab); cursor: pointer; white-space: nowrap; flex-shrink: 0; }
        .cat-chip.active { background: var(--grad-primary); border-color: transparent; color: #fff; }

        .apk-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(275px, 1fr)); gap: 16px; }
        .apk-card { background: var(--bg-input); border: 1px solid rgba(255,255,255,0.14); border-radius: 20px; overflow: hidden; display: flex; flex-direction: column; justify-content: space-between; transition: 0.25s; }
        .apk-card:hover { transform: translateY(-4px); border-color: var(--cyber-cyan); box-shadow: 0 14px 32px rgba(0,0,0,0.6); }
        .apk-card.is-maint { border-color: rgba(255, 59, 107, 0.45); opacity: 0.92; }

        .apk-thumb-wrap { position: relative; width: 100%; aspect-ratio: 16 / 9; background: #070414; overflow: hidden; cursor: pointer; }
        .apk-thumb-bg-blur { position: absolute; inset: -10px; width: calc(100% + 20px); height: calc(100% + 20px); object-fit: cover; filter: blur(14px) brightness(0.45); transform: scale(1.08); }
        .apk-thumb-main { position: relative; z-index: 1; width: 100%; height: 100%; object-fit: cover; object-position: center 20%; display: block; }
        .apk-thumb-overlay { position: absolute; inset: 0; z-index: 2; background: linear-gradient(to top, rgba(11,7,28,0.92) 0%, rgba(11,7,28,0.12) 55%, transparent 100%); pointer-events: none; }
        .apk-badges-top { position: absolute; top: 9px; left: 9px; right: 9px; z-index: 3; display: flex; justify-content: space-between; gap: 6px; flex-wrap: wrap; }
        .apk-pill { padding: 4px 10px; border-radius: 999px; font-size: 0.67rem; font-weight: 800; backdrop-filter: blur(8px); display: inline-flex; align-items: center; gap: 5px; }
        .pill-direct { background: rgba(0,245,160,0.24); border: 1px solid rgba(0,245,160,0.55); color: var(--neon-mint); }
        .pill-bypass { background: rgba(255,190,11,0.26); border: 1px solid rgba(255,190,11,0.65); color: var(--sunset-gold); }
        .pill-video { background: rgba(249,83,198,0.32); border: 1px solid rgba(249,83,198,0.65); color: #fff; }
        .pill-maint { background: rgba(255,59,107,0.34); border: 1px solid rgba(255,59,107,0.75); color: #ff9ab3; }
        .apk-meta-bottom { position: absolute; bottom: 8px; left: 11px; right: 11px; z-index: 3; display: flex; justify-content: space-between; font-size: 0.71rem; font-family: 'JetBrains Mono', monospace; color: var(--cyber-cyan); }
        .apk-body { padding: 14px; flex: 1; display: flex; flex-direction: column; justify-content: space-between; gap: 11px; }
        .apk-cat-tag { font-size: 0.67rem; font-weight: 800; text-transform: uppercase; color: var(--cyber-magenta); }
        .apk-title { font-size: 1rem; font-weight: 800; color: var(--text-heading); margin: 3px 0 5px; cursor: pointer; }
        .apk-desc-short { font-size: 0.78rem; color: var(--text-sub); line-height: 1.48; display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden; }
        .apk-actions { display: grid; grid-template-columns: auto 1fr; gap: 8px; padding-top: 8px; border-top: 1px solid rgba(255,255,255,0.1); }

        .detail-hero-grid { display: grid; grid-template-columns: 1.1fr 1fr; gap: 18px; align-items: start; }
        .detail-banner-box { position: relative; width: 100%; aspect-ratio: 16 / 9; border-radius: 18px; overflow: hidden; border: 1px solid var(--border-cyan); background: #060311; }
        .detail-info-panel { background: var(--bg-input); border: 1px solid rgba(255,255,255,0.12); border-radius: 18px; padding: 16px; }
        .maint-lock-banner { background: rgba(255, 59, 107, 0.14); border: 1px solid rgba(255, 59, 107, 0.55); border-radius: 15px; padding: 14px; color: #ff9ab3; font-size: 0.85rem; line-height: 1.5; text-align: center; }

        .step-bar { display: flex; gap: 8px; flex-wrap: wrap; margin-bottom: 16px; }
        .step-chip { padding: 7px 13px; border-radius: 999px; font-size: 0.75rem; font-weight: 700; background: rgba(255,255,255,0.06); border: 1px solid rgba(255,255,255,0.14); color: var(--text-sub); }
        .step-chip.active { border-color: var(--cyber-cyan); color: var(--cyber-cyan); }
        .step-chip.done { border-color: var(--neon-mint); color: var(--neon-mint); background: rgba(0,245,160,0.1); }
        .meta-strip { display: grid; grid-template-columns: repeat(3, 1fr); gap: 8px; margin-bottom: 16px; }
        .meta-box { background: var(--bg-input); border: 1px solid rgba(255,255,255,0.12); border-radius: 15px; padding: 11px 8px; text-align: center; }
        .meta-box span { display: block; font-size: 0.65rem; color: var(--text-sub); text-transform: uppercase; font-weight: 700; }
        .meta-box strong { display: block; font-size: 0.85rem; margin-top: 4px; color: var(--sunset-gold); }
        .task-grid { display: grid; gap: 9px; margin-bottom: 16px; }
        .task-card { display: flex; justify-content: space-between; align-items: center; gap: 10px; background: var(--bg-input); border: 1px solid rgba(255,255,255,0.12); border-radius: 15px; padding: 12px 14px; }
        .task-card.done { border-color: var(--neon-mint); background: rgba(0,245,160,0.08); }
        .task-left { display: flex; align-items: center; gap: 11px; min-width: 0; }
        .task-icon { width: 38px; height: 38px; border-radius: 11px; background: rgba(255,255,255,0.08); display: flex; align-items: center; justify-content: center; flex-shrink: 0; }
        .task-title { font-size: 0.85rem; font-weight: 700; color: var(--text-main); }
        .task-sub { font-size: 0.72rem; color: var(--text-sub); }
        .timer-panel, .reward-panel { display: none; text-align: center; background: var(--bg-input); border: 1px solid var(--cyber-cyan); border-radius: 18px; padding: 18px; margin-bottom: 14px; }
        .reward-panel { border-color: var(--neon-mint); background: rgba(0,245,160,0.08); margin-top: 14px; }
        .timer-ring { width: 74px; height: 74px; border-radius: 50%; margin: 10px auto; border: 3px solid var(--cyber-magenta); display: flex; align-items: center; justify-content: center; font-family: 'JetBrains Mono', monospace; font-size: 1.4rem; font-weight: 800; color: var(--neon-mint); }
        .key-display-box { background: rgba(6, 3, 17, 0.85); border: 2px dashed var(--neon-mint); border-radius: 14px; padding: 14px; margin: 12px 0; font-family: 'JetBrains Mono', monospace; font-size: 0.96rem; font-weight: 800; color: var(--neon-mint); word-break: break-all; }
        .script-quick-box { display: flex; align-items: center; justify-content: space-between; gap: 10px; flex-wrap: wrap; background: rgba(6, 3, 17, 0.85); border: 1px solid rgba(0,242,254,0.34); border-radius: 14px; padding: 12px 14px; margin: 10px 0; }
        .script-code-text { font-family: 'JetBrains Mono', monospace; font-size: 0.76rem; color: var(--cyber-cyan); word-break: break-all; flex: 1; white-space: pre-wrap; }
        .video-embed-box { width: 100%; aspect-ratio: 16 / 9; border-radius: 15px; overflow: hidden; border: 1px solid var(--border-cyan); background: #04020a; margin: 10px 0; }
        .video-embed-box iframe, .video-embed-box video { width: 100%; height: 100%; border: none; object-fit: cover; }
        .tiktok-card-banner { display: flex; align-items: center; justify-content: space-between; gap: 10px; flex-wrap: wrap; background: rgba(0,242,254,0.12); border: 1px solid rgba(0,242,254,0.38); border-radius: 15px; padding: 13px 15px; margin: 10px 0; }

        .btn { border: none; border-radius: 13px; padding: 11px 16px; font-size: 0.83rem; font-weight: 800; cursor: pointer; display: inline-flex; align-items: center; justify-content: center; gap: 7px; color: #fff; text-decoration: none; transition: 0.18s; }
        .btn:active:not(:disabled) { transform: scale(0.97); }
        .btn:disabled { opacity: 0.45; cursor: not-allowed; }
        .btn-grad { background: var(--grad-primary); color: #fff; text-shadow: 0 1px 3px rgba(0,0,0,0.5); }
        .btn-mint { background: var(--grad-mint); color: #04140e; font-weight: 900; text-shadow: none; }
        .btn-gold { background: var(--grad-gold); color: #160900; font-weight: 900; text-shadow: none; }
        .btn-cyan { background: var(--grad-cyan); color: #04121c; font-weight: 900; text-shadow: none; }
        .btn-danger { background: var(--danger); color: #fff; }
        .btn-ghost { background: rgba(255,255,255,0.08); border: 1px solid rgba(255,255,255,0.16); color: var(--text-main); }
        .btn-sm { padding: 7px 12px; font-size: 0.74rem; border-radius: 10px; }

        .input-field, .select-field, .textarea-field { width: 100%; background: var(--bg-input); border: 1px solid rgba(255,255,255,0.18); border-radius: 13px; padding: 11px 13px; color: var(--text-main); font-size: 0.85rem; outline: none; color-scheme: dark; }
        .select-field option { background: #120b29; color: #fff; }
        .textarea-field { resize: vertical; min-height: 80px; line-height: 1.5; }
        .input-field:focus, .select-field:focus, .textarea-field:focus { border-color: var(--cyber-cyan); }

        .switch-row { display: flex; align-items: center; justify-content: space-between; gap: 12px; background: rgba(255,255,255,0.05); border: 1px solid rgba(255,255,255,0.12); border-radius: 13px; padding: 11px 14px; }
        .switch { position: relative; display: inline-block; width: 46px; height: 25px; flex-shrink: 0; }
        .switch input { opacity: 0; width: 0; height: 0; }
        .slider { position: absolute; cursor: pointer; inset: 0; background: rgba(255,255,255,0.2); transition: .3s; border-radius: 999px; }
        .slider:before { position: absolute; content: ""; height: 19px; width: 19px; left: 3px; bottom: 3px; background: #fff; transition: .3s; border-radius: 50%; }
        input:checked + .slider { background: var(--grad-gold); }
        input:checked + .slider:before { transform: translateX(21px); }

        .stats-row { display: grid; grid-template-columns: repeat(auto-fit, minmax(105px, 1fr)); gap: 9px; margin-bottom: 18px; }
        .stat-tile { background: var(--bg-input); border: 1px solid rgba(255,255,255,0.12); border-radius: 16px; padding: 12px 10px; text-align: center; }
        .stat-tile span { font-size: 0.65rem; color: var(--text-sub); text-transform: uppercase; font-weight: 700; }
        .stat-tile strong { display: block; font-size: 1.4rem; font-weight: 900; margin-top: 3px; color: var(--sunset-gold); }
        .admin-subtabs { display: flex; gap: 7px; overflow-x: auto; margin-bottom: 16px; padding-bottom: 12px; border-bottom: 1px solid rgba(255,255,255,0.12); scrollbar-width: none; }
        .admin-subtabs::-webkit-scrollbar { display: none; }
        .admin-subtabs .btn { white-space: nowrap; flex-shrink: 0; }

        .table-container { overflow-x: auto; border-radius: 15px; border: 1px solid rgba(255,255,255,0.12); background: var(--bg-input); }
        table { width: 100%; border-collapse: collapse; min-width: 860px; font-size: 0.83rem; }
        th, td { text-align: left; padding: 11px 13px; border-bottom: 1px solid rgba(255,255,255,0.08); color: var(--text-main); }
        th { color: var(--text-sub); font-size: 0.7rem; text-transform: uppercase; }
        .mono-key { font-family: 'JetBrains Mono', monospace; font-weight: 700; color: var(--sunset-gold); font-size: 0.78rem; word-break: break-all; }
        .badge { padding: 4px 10px; border-radius: 999px; font-size: 0.67rem; font-weight: 800; text-transform: uppercase; display: inline-block; }
        .badge-unused { background: rgba(255,190,11,0.22); color: var(--sunset-gold); }
        .badge-used { background: rgba(0,245,160,0.22); color: var(--neon-mint); }
        .badge-banned { background: rgba(255,59,107,0.28); color: #ff9ab3; }
        .badge-expired { background: rgba(160,150,190,0.25); color: #d6cbf2; }

        .device-row { display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 10px; background: var(--bg-input); border: 1px solid rgba(255,255,255,0.12); border-radius: 14px; padding: 12px 14px; margin-bottom: 8px; }
        .cfg-grid-2 { display: grid; grid-template-columns: 1fr 1fr; gap: 10px; margin-bottom: 11px; }
        .cfg-grid-3 { display: grid; grid-template-columns: repeat(3, 1fr); gap: 9px; margin-bottom: 11px; }
        .cfg-label { font-size: 0.74rem; color: var(--text-sub); display: block; margin-bottom: 5px; font-weight: 700; }
        .admin-apk-layout { display: grid; grid-template-columns: 1.05fr 1.15fr; gap: 16px; }
        .img-preview-box { width: 100%; height: 130px; border-radius: 12px; border: 1px dashed rgba(0,242,254,0.35); background: rgba(6, 3, 17, 0.7); overflow: hidden; margin-top: 6px; display: flex; align-items: center; justify-content: center; color: var(--text-sub); font-size: 0.75rem; text-align: center; padding: 8px; }
        .img-preview-box img { width: 100%; height: 100%; object-fit: cover; border-radius: 8px; display: block; }

        .modal-backdrop { display: none; position: fixed; inset: 0; z-index: 999; background: rgba(5,2,14,0.88); backdrop-filter: blur(12px); align-items: center; justify-content: center; padding: 14px; }
        .modal-box { width: 100%; max-width: 520px; background: linear-gradient(160deg, #180d33 0%, #0d061f 100%); border: 1px solid var(--border-glow); border-radius: 22px; padding: 20px; max-height: 90vh; overflow-y: auto; }
        .bill-ticket { background: #080414; border: 1px dashed rgba(0,242,254,0.45); border-radius: 16px; padding: 16px; margin: 12px 0; }
        .bill-row { display: flex; justify-content: space-between; align-items: center; gap: 10px; padding: 6px 0; border-bottom: 1px solid rgba(255,255,255,0.05); font-size: 0.83rem; }
        .bill-label { color: var(--text-sub); font-weight: 600; }
        .bill-val { color: #fff; font-weight: 700; text-align: right; }

        .toast {
            position: fixed; top: 48px; right: 16px; z-index: 99999; min-width: 240px; max-width: 390px;
            background: rgba(18,10,38,0.97); border: 1px solid var(--cyber-cyan); border-left: 5px solid var(--cyber-cyan);
            color: #fff; padding: 12px 15px; border-radius: 15px; display: none; align-items: center; gap: 11px; box-shadow: 0 12px 35px rgba(0,0,0,0.7); font-size: 0.84rem; font-weight: 700;
        }
        .toast.success { border-color: var(--neon-mint); border-left-color: var(--neon-mint); }
        .toast.error { border-color: var(--danger); border-left-color: var(--danger); }

        .site-dark-footer { margin-top: 22px; background: var(--bg-card); backdrop-filter: blur(var(--glass-blur)); border: 1px solid rgba(255,255,255,0.12); border-radius: var(--card-radius); padding: 20px; }
        .footer-top-grid { display: grid; grid-template-columns: 1.25fr 1fr; gap: 16px; padding-bottom: 16px; border-bottom: 1px solid rgba(255,255,255,0.1); }
        .footer-heading { font-size: 0.9rem; font-weight: 900; color: var(--text-main); margin-bottom: 7px; display: flex; align-items: center; gap: 8px; }
        .footer-copy { font-size: 0.79rem; color: var(--text-sub); line-height: 1.55; }
        .contact-icons-row { display: flex; flex-wrap: wrap; gap: 9px; margin-top: 12px; }
        .contact-icon-btn { display: inline-flex; align-items: center; gap: 8px; padding: 8px 13px; border-radius: 12px; background: var(--bg-input); border: 1px solid rgba(255,255,255,0.16); color: var(--text-main); text-decoration: none; font-size: 0.78rem; font-weight: 800; }
        .contact-icon-circle { width: 23px; height: 23px; border-radius: 7px; display: inline-flex; align-items: center; justify-content: center; font-size: 0.82rem; }
        .footer-bottom-note { padding-top: 12px; display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 8px; font-size: 0.73rem; color: var(--text-sub); }

        @media (max-width: 960px) {
            .admin-apk-layout, .detail-hero-grid { grid-template-columns: 1fr; }
        }
        @media (max-width: 780px) {
            .footer-top-grid, .cfg-grid-2, .cfg-grid-3 { grid-template-columns: 1fr; }
            .task-add-grid, .admin-key-grid { grid-template-columns: 1fr !important; }
            .nav-tabs { display: none; }
            .mobile-quick-actions { display: flex; }
            .mobile-bottom-nav { display: block; }
            .wrapper { padding: 10px 10px calc(92px + var(--safe-bottom)); }
            .navbar { padding: 10px 13px; border-radius: 18px; margin-bottom: 12px; }
            .glass-card { padding: 15px 12px; border-radius: 20px; }
            .section-heading { font-size: 1.16rem; }
            .apk-grid { grid-template-columns: 1fr; gap: 13px; }
            .toast { top: 44px; right: 10px; left: 10px; max-width: none; }
        }
    </style>
</head>
<body>
    <div class="global-media-bg" id="globalMediaBg"></div>
    <div class="global-media-overlay" id="globalMediaOverlay"></div>
    <div class="bg-aurora" id="defaultAuroraBg"></div>
    <div class="bg-grid" id="defaultGridBg"></div>

    <div class="maint-full-screen" id="siteMaintenanceOverlay">
        <div class="maint-box-card">
            <div style="font-size:2.4rem; color:var(--danger); margin-bottom:10px;"><i class="fas fa-tools"></i></div>
            <h2 style="font-size:1.3rem; font-weight:900; margin-bottom:8px;">WEBSITE ĐANG BẢO TRÌ NÂNG CẤP</h2>
            <p id="maintenanceCustomMessage" style="font-size:0.86rem; color:var(--text-sub); line-height:1.6; margin-bottom:18px;">
                Hệ thống đang được cập nhật tính năng mới để phục vụ bạn tốt hơn. Vui lòng quay lại sau ít phút!
            </p>
            <div style="display:flex; gap:10px; justify-content:center; flex-wrap:wrap;">
                <button class="btn btn-ghost btn-sm" onclick="location.reload()"><i class="fas fa-rotate"></i> Tải Lại</button>
                <button class="btn btn-gold btn-sm" onclick="handleAdminTabClick()"><i class="fas fa-shield-alt"></i> Đăng Nhập Admin</button>
            </div>
        </div>
    </div>

    <div class="ambient-particles-layer" id="ambientParticlesLayer"></div>
    <div id="bgMusicMediaHost" style="position:fixed; width:1px; height:1px; left:-9999px; top:-9999px; overflow:hidden; pointer-events:none;"></div>

    <button class="wallpaper-eye-btn" id="wallpaperPeekBtn" onclick="toggleWallpaperPeekMode()" title="Ẩn tạm các ô để ngắm ảnh/video nền">
        <i class="fas fa-eye" id="wallpaperPeekIcon"></i>
        <span id="wallpaperPeekText">Ngắm Nền</span>
    </button>

    <div class="marquee-bar" id="marqueeBarWrap">
        <span class="marquee-tag" id="marqueeTagBadge"><i class="fas fa-bullhorn"></i> Thông Báo</span>
        <div class="marquee-track">
            <span class="marquee-content" id="marqueeDisplay">⚡ DuyAh VNX • VIP Store: Kho Script tổng hợp, Hệ thống Get Key DUYAH-VNX-XXXXXXXXXXXXXXXXXXXXXXXXXXXXX tự động & Kho File APK Mod mới nhất!</span>
        </div>
    </div>

    <div class="wrapper">
        <header class="navbar">
            <div class="brand" onclick="switchPublicTab('scripts')">
                <div class="brand-avatar">
                    <img id="headerBrandAvatarImg" src="https://i.ibb.co/vvqb2ZNJ/images-1.jpg" referrerpolicy="no-referrer" alt="DuyAh VNX">
                    <span class="online-dot"></span>
                </div>
                <div>
                    <div class="brand-title" style="display:flex; align-items:center; gap:6px; flex-wrap:wrap;">
                        <span id="headerBrandNameText">DuyAh VNX</span>
                        <span id="headerVerifiedBadgeSlot"></span>
                    </div>
                    <div class="brand-sub" id="headerBrandSubText">Script Hub • Auto Key • APK Store</div>
                </div>
            </div>

            <div class="mobile-quick-actions">
                <button class="btn btn-cyan btn-sm" id="mobileUpdateBtn" onclick="openUpdateChangelogModal(true)"><i class="fas fa-bell"></i> Update</button>
                <button class="btn btn-gold btn-sm" onclick="switchPublicTab('getkey')"><i class="fas fa-key"></i> Key Free</button>
            </div>

            <nav class="nav-tabs" id="desktopLiquidNav">
                <div class="liquid-pill-indicator" id="desktopLiquidPill"></div>
                <button class="nav-btn active" data-tab="scripts" id="tabBtnScripts" onclick="switchPublicTab('scripts')">
                    <i class="fas fa-code"></i> Kho Script <span class="nav-badge-count" id="navScriptCount">0</span>
                </button>
                <button class="nav-btn" data-tab="getkey" id="tabBtnGetKey" onclick="switchPublicTab('getkey')">
                    <i class="fas fa-key"></i> Lấy Key Free
                </button>
                <button class="nav-btn" data-tab="apkstore" id="tabBtnApkStore" onclick="switchPublicTab('apkstore')">
                    <i class="fab fa-android"></i> Kho File APK <span class="nav-badge-count" id="navApkCount">0</span>
                </button>
                <button class="nav-btn" data-tab="checkkey" id="tabBtnCheckKey" onclick="switchPublicTab('checkkey')">
                    <i class="fas fa-search"></i> Check Key
                </button>
            </nav>
        </header>

        <div class="update-notice-banner" id="publicUpdateBanner">
            <div style="display:flex; align-items:center; gap:10px; min-width:0; flex:1;">
                <span class="update-pulse-dot"></span>
                <div style="min-width:0;">
                    <div style="display:flex; align-items:center; gap:7px; flex-wrap:wrap;">
                        <span class="badge badge-used" id="publicUpdateVersionBadge">UPDATE v3.5</span>
                        <strong id="publicUpdateTitleText" style="font-size:0.88rem; color:var(--text-heading);">Cập Nhật Hệ Thống Mới Nhất</strong>
                        <span id="publicUpdateDateText" style="font-size:0.71rem; color:var(--text-sub);"></span>
                    </div>
                    <div id="publicUpdateShortPreview" style="font-size:0.77rem; color:var(--text-sub); margin-top:3px; white-space:nowrap; overflow:hidden; text-overflow:ellipsis; max-width:660px;">
                        Nâng cấp định dạng Key bảo mật 29 ký tự & tối ưu toàn bộ Script mới nhất.
                    </div>
                </div>
            </div>
            <button class="btn btn-cyan btn-sm" onclick="openUpdateChangelogModal(true)">
                <i class="fas fa-sparkles"></i> Xem Chi Tiết Update
            </button>
        </div>

                <div class="quick-guide-card" id="quickGuideCard">
            <div class="quick-guide-header" onclick="toggleQuickGuideBox()">
                <div style="display:flex; align-items:center; gap:8px;">
                    <span style="color:var(--sunset-gold); font-size:0.95rem;"><i class="fas fa-book-open"></i></span>
                    <strong style="font-size:0.86rem; color:var(--text-heading);">Hướng Dẫn Sử Dụng Nhanh (3 Bước Đơn Giản)</strong>
                </div>
                <span class="btn btn-ghost btn-sm" style="padding:4px 10px; font-size:0.7rem;" id="quickGuideToggleLabel">Thu Gọn</span>
            </div>
            <div class="quick-guide-steps" id="quickGuideStepsGrid">
                <div class="guide-step-item">
                    <div class="guide-step-num">1</div>
                    <div>
                        <div style="font-size:0.8rem; font-weight:800; color:var(--neon-mint);">Lấy Key Free (Tự Lưu Tiến Độ)</div>
                        <div style="font-size:0.72rem; color:var(--text-sub); margin-top:2px; line-height:1.45;">Vào mục <b>Lấy Key Free</b>, làm nhiệm vụ (TikTok, YouTube hoặc vượt <b>Link4M</b>) và đợi xác minh để nhận mã 29 ký tự.</div>
                    </div>
                </div>
                <div class="guide-step-item">
                    <div class="guide-step-num">2</div>
                    <div>
                        <div style="font-size:0.8rem; font-weight:800; color:var(--cyber-cyan);">Chọn Script & Tự Gắn Key</div>
                        <div style="font-size:0.72rem; color:var(--text-sub); margin-top:2px; line-height:1.45;">Mở <b>Kho Script</b>, chọn bản muốn chạy — hệ thống tự điền sẵn Key vừa lấy vào code, chỉ cần bấm <b>COPY CODE</b>.</div>
                    </div>
                </div>
                <div class="guide-step-item">
                    <div class="guide-step-num">3</div>
                    <div>
                        <div style="font-size:0.8rem; font-weight:800; color:var(--sunset-gold);">Dán Vào Executor & Chạy</div>
                        <div style="font-size:0.72rem; color:var(--text-sub); margin-top:2px; line-height:1.45;">Mở Roblox + Executor (tải ở <b>Kho File APK</b> nếu chưa có), dán đoạn code vừa copy và bấm <b>Execute</b>.</div>
                    </div>
                </div>
            </div>
        </div>

        <main id="viewScripts">
            <div class="glass-card">
                <div style="display:flex; justify-content:space-between; align-items:flex-start; flex-wrap:wrap; gap:12px; margin-bottom:14px;">
                    <div>
                        <h1 class="section-heading">⚔️ Kho Script VIP Tuyển Chọn</h1>
                        <p class="section-desc" style="margin-bottom:0;">
                            Bấm vào từng Script để mở <b>Tab Chi Tiết</b>, ghép sẵn Key vào code chạy, xem video hướng dẫn hoặc báo lỗi nhanh.
                        </p>
                    </div>
                    <div style="display:flex; gap:8px; flex:1 1 300px; max-width:420px;">
                        <input type="text" class="input-field" id="publicScriptSearch" placeholder="🔍 Tìm tên script, game..." oninput="renderPublicScriptsStore()">
                        <select class="select-field" id="publicScriptSort" style="width:auto; flex-shrink:0;" onchange="renderPublicScriptsStore()">
                            <option value="newest">Mới nhất</option>
                            <option value="popular">Hot nhất</option>
                            <option value="active_only">Đang HĐ</option>
                        </select>
                    </div>
                </div>

                <div class="hero-status-bar">
                    <div class="hero-stat-pill">
                        <div class="hero-stat-icon" style="color:var(--neon-mint);"><i class="fas fa-signal"></i></div>
                        <div><div class="hero-stat-lbl">Máy Chủ</div><div class="hero-stat-val" style="color:var(--neon-mint);">Realtime 99.9%</div></div>
                    </div>
                    <div class="hero-stat-pill">
                        <div class="hero-stat-icon" style="color:var(--cyber-cyan);"><i class="fas fa-mobile-screen"></i></div>
                        <div><div class="hero-stat-lbl">Thiết Bị</div><div class="hero-stat-val">Android • iOS • PC</div></div>
                    </div>
                    <div class="hero-stat-pill">
                        <div class="hero-stat-icon" style="color:var(--sunset-gold);"><i class="fas fa-key"></i></div>
                        <div><div class="hero-stat-lbl">Định Dạng Key</div><div class="hero-stat-val mono" style="font-size:0.68rem;">DUYAH-VNX-XXXXX... (29 ký tự)</div></div>
                    </div>
                    <div class="hero-stat-pill">
                        <div class="hero-stat-icon" style="color:var(--cyber-magenta);"><i class="fas fa-code-branch"></i></div>
                        <div><div class="hero-stat-lbl">Kho Script</div><div class="hero-stat-val" id="heroScriptTotalVal">0 Bản</div></div>
                    </div>
                </div>

                <div class="apk-toolbar">
                    <div class="apk-cats" id="publicScriptCatBar">
                        <button class="cat-chip active" data-cat="ALL" onclick="setPublicScriptCategory('ALL')">🔥 Tất Cả</button>
                        <button class="cat-chip" data-cat="Blox Fruits" onclick="setPublicScriptCategory('Blox Fruits')">🏴‍☠️ Blox Fruits</button>
                        <button class="cat-chip" data-cat="Kaitun" onclick="setPublicScriptCategory('Kaitun')">🤖 Kaitun</button>
                        <button class="cat-chip" data-cat="Other Game" onclick="setPublicScriptCategory('Other Game')">🎮 Game Khác</button>
                    </div>
                    <button class="btn btn-gold btn-sm" onclick="switchPublicTab('getkey')">
                        <i class="fas fa-key"></i> Lấy Key Free Ngay
                    </button>
                </div>

                <div class="apk-grid" id="publicScriptsGrid"></div>
            </div>
        </main>

        <section id="viewItemDetail" style="display:none;">
            <div class="glass-card">
                <div style="display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:10px; margin-bottom:16px; padding-bottom:12px; border-bottom:1px solid rgba(255,255,255,0.09);">
                    <button class="btn btn-ghost btn-sm" id="detailBackBtn" onclick="goBackFromDetailTab()">
                        <i class="fas fa-arrow-left"></i> Quay Lại Danh Sách
                    </button>
                    <div id="detailTopBadges" style="display:flex; gap:6px; flex-wrap:wrap;"></div>
                </div>

                <div class="detail-hero-grid">
                    <div>
                        <div class="detail-banner-box" id="detailBannerBox"></div>
                        <div id="detailVideoArea" style="margin-top:12px;"></div>
                    </div>

                    <div class="detail-info-panel">
                        <div id="detailCategoryTag" class="apk-cat-tag" style="margin-bottom:4px;">DANH MỤC</div>
                        <h2 class="section-heading" id="detailTitle" style="font-size:1.38rem; margin-bottom:6px;">Tên Sản Phẩm</h2>
                        <div id="detailMetaLine" class="mono" style="font-size:0.77rem; color:var(--cyber-cyan); margin-bottom:14px;"></div>

                        <div style="background:rgba(7,4,20,0.75); border:1px solid rgba(255,255,255,0.1); border-radius:14px; padding:13px; margin-bottom:14px;">
                            <div style="font-size:0.73rem; font-weight:800; color:var(--sunset-gold); text-transform:uppercase; margin-bottom:6px;">
                                <i class="fas fa-align-left"></i> Chi Tiết & Tính Năng Nổi Bật
                            </div>
                            <div id="detailDescText" style="font-size:0.84rem; color:var(--text-main); white-space:pre-line; line-height:1.6;"></div>
                        </div>

                        <div id="detailActionZone"></div>
                    </div>
                </div>
            </div>
        </section>

        <section id="viewGetKey" style="display:none;">
            <div class="glass-card">
                <div style="display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:8px; margin-bottom:6px;">
                    <h2 class="section-heading" style="margin-bottom:0;">🔑 Lấy Key Tự Động (DUYAH-VNX-XXXXXXXXXXXXXXXXXXXXXXXXXXXXX)</h2>
                    <button class="btn btn-ghost btn-sm" id="resetGetKeyProgressBtn" style="display:none;" onclick="resetSavedGetKeyProgress(true)"><i class="fas fa-rotate-left"></i> Làm Lại Tiến Độ</button>
                </div>
                <p class="section-desc">
                    Hoàn thành các nhiệm vụ bên dưới (hỗ trợ cả vượt <b>Link4M / Rút gọn</b>) và giữ trang mở trong <b id="descWaitSec" style="color:var(--sunset-gold);">60 giây</b> để nhận mã <b class="mono" style="color:var(--neon-mint);">DUYAH-VNX-XXXXXXXXXXXXXXXXXXXXXXXXXXXXX</b>. <b>Tiến độ tự động lưu</b> ngay cả khi tải lại trang.
                </p>

                <div class="step-bar">
                    <span class="step-chip active" id="chipStep1">1. Nhiệm Vụ (<span id="taskCounterText">0/0</span>)</span>
                    <span class="step-chip" id="chipStep2">2. Đợi Xác Minh (<span id="chipWaitText">60s</span>)</span>
                    <span class="step-chip" id="chipStep3">3. Nhận Key</span>
                </div>

                <div class="meta-strip">
                    <div class="meta-box"><span>Định Dạng Key</span><strong class="mono" style="color:var(--neon-mint); font-size:0.68rem;">DUYAH-VNX-XXXXX... (29)</strong></div>
                    <div class="meta-box"><span>Thời Hạn</span><strong id="metaFreeDuration">1 Ngày</strong></div>
                    <div class="meta-box"><span>Thiết Bị</span><strong id="metaFreeDevices">1 Máy</strong></div>
                </div>

                <div class="task-grid" id="publicTaskList"></div>

                <div class="timer-panel" id="timerPanel">
                    <div style="font-size:0.88rem; font-weight:700; color:var(--cyber-cyan);">⏳ Đang xác minh phiên...</div>
                    <div class="timer-ring" id="countdownDisplay">60</div>
                    <div style="font-size:0.78rem; color:var(--text-sub);">Vui lòng không đóng tab này cho đến khi bộ đếm về <b>0s</b>.</div>
                </div>

                <button class="btn btn-mint" id="claimKeyBtn" style="width:100%; padding:15px;" disabled onclick="claimTaskKey()">
                    <i class="fas fa-lock"></i> HOÀN THÀNH NHIỆM VỤ ĐỂ MỞ KHÓA KEY
                </button>

                <div class="reward-panel" id="rewardPanel">
                    <div style="font-size:0.95rem; font-weight:800; color:var(--neon-mint);">🎉 Xác Minh Thành Công! Mã Key Của Bạn:</div>
                    <div class="key-display-box" id="generatedKeyText">DUYAH-VNX-00000000000000000000000000000</div>
                    <div style="font-size:0.78rem; color:var(--text-sub); margin-bottom:14px;" id="generatedKeyMeta"></div>
                    <div style="display:grid; grid-template-columns:repeat(3, 1fr); gap:8px;">
                        <button class="btn btn-grad btn-sm" style="padding:12px;" onclick="copyGeneratedKey()"><i class="fas fa-copy"></i> COPY KEY</button>
                        <button class="btn btn-gold btn-sm" style="padding:12px;" onclick="copyLatestBill()"><i class="fas fa-receipt"></i> COPY BILL</button>
                        <button class="btn btn-cyan btn-sm" style="padding:12px;" onclick="switchPublicTab('scripts')"><i class="fas fa-code"></i> CHỌN SCRIPT</button>
                    </div>
                </div>
            </div>
        </section>

        <section id="viewApkStore" style="display:none;">
            <div class="glass-card">
                <div style="display:flex; justify-content:space-between; align-items:flex-start; flex-wrap:wrap; gap:12px; margin-bottom:14px;">
                    <div>
                        <h2 class="section-heading">📦 Kho File APK & Executor VIP</h2>
                        <p class="section-desc" style="margin-bottom:0;">Bấm vào thẻ APK để xem chi tiết, video cài đặt và tải trực tiếp hoặc vượt link.</p>
                    </div>
                    <div style="min-width:220px; flex:0 1 300px;">
                        <input type="text" class="input-field" id="publicApkSearch" placeholder="🔍 Tìm tên APK..." oninput="renderPublicApkStore()">
                    </div>
                </div>

                <div class="apk-toolbar">
                    <div class="apk-cats" id="publicApkCatBar">
                        <button class="cat-chip active" data-cat="ALL" onclick="setPublicApkCategory('ALL')">🔥 Tất Cả</button>
                        <button class="cat-chip" data-cat="Roblox Executor" onclick="setPublicApkCategory('Roblox Executor')">🤖 Executor</button>
                        <button class="cat-chip" data-cat="Game Mod" onclick="setPublicApkCategory('Game Mod')">🎮 Game Mod</button>
                        <button class="cat-chip" data-cat="Tool VIP" onclick="setPublicApkCategory('Tool VIP')">⚡ Tool VIP</button>
                    </div>
                    <div style="font-size:0.78rem; color:var(--text-sub);">Hiển thị <b id="showingApkCount" style="color:var(--cyber-cyan);">0</b> tệp</div>
                </div>

                <div class="apk-grid" id="publicApkGrid"></div>
            </div>
        </section>

        <section id="viewCheckKey" style="display:none;">
            <div class="glass-card">
                <h2 class="section-heading">🔍 Kiểm Tra Trạng Thái Key</h2>
                <p class="section-desc">Dán mã <span class="mono" style="color:var(--neon-mint);">DUYAH-VNX-XXXXXXXXXXXXXXXXXXXXXXXXXXXXX</span> để kiểm tra thời hạn, lượt dùng, thiết bị & trạng thái Ban.</p>
                <div style="display:flex; gap:10px; flex-wrap:wrap;">
                    <input type="text" class="input-field mono" id="checkKeyInput" style="flex:1; min-width:200px;" placeholder="DUYAH-VNX-XXXXXXXXXXXXXXXXXXXXXXXXXXXXX" onkeydown="if(event.key==='Enter') runPublicCheckKey()">
                    <button class="btn btn-grad" style="padding:12px 24px;" onclick="runPublicCheckKey()"><i class="fas fa-search"></i> Kiểm Tra</button>
                </div>
                <div id="checkKeyResultBox" style="margin-top:18px; display:none;"></div>

                <div style="margin-top:22px; padding-top:16px; border-top:1px solid rgba(255,255,255,0.12);">
                    <div style="font-size:0.88rem; font-weight:800; color:var(--sunset-gold); margin-bottom:10px;">
                        <i class="fas fa-history"></i> Key Bạn Đã Lấy Gần Đây Trên Máy Này
                    </div>
                    <div id="mySavedKeysHistory"></div>
                </div>
            </div>
        </section>

        <section id="viewAdmin" style="display:none;">
            <div class="glass-card">
                <div style="display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:10px; margin-bottom:16px;">
                    <div>
                        <h2 class="section-heading" style="margin-bottom:2px;">👑 Bảng Điều Khiển Admin</h2>
                        <div style="font-size:0.78rem; color:var(--text-sub);">Quản lý Key (Tạo / Gia Hạn / Reset Máy / Ban / Giới Hạn Lượt), Script, APK, Giao Diện, Update & Discord Log</div>
                    </div>
                    <button class="btn btn-danger btn-sm" onclick="adminLogout()"><i class="fas fa-sign-out-alt"></i> Đăng Xuất</button>
                </div>

                <div class="stats-row">
                    <div class="stat-tile"><span>Tổng Key</span><strong id="statTotal">0</strong></div>
                    <div class="stat-tile"><span>Đã Dùng</span><strong id="statUsed">0</strong></div>
                    <div class="stat-tile"><span>Chưa Dùng</span><strong id="statUnused">0</strong></div>
                    <div class="stat-tile"><span>Ban/Hết Hạn</span><strong id="statBad">0</strong></div>
                    <div class="stat-tile"><span>Script</span><strong id="statTotalScripts">0</strong></div>
                    <div class="stat-tile"><span>File APK</span><strong id="statTotalApks">0</strong></div>
                </div>

                <div class="admin-subtabs">
                    <button class="btn btn-grad btn-sm" id="subBtnKeys" onclick="switchAdminSubTab('keys')"><i class="fas fa-key"></i> Quản Lý Key</button>
                    <button class="btn btn-ghost btn-sm" id="subBtnScripts" onclick="switchAdminSubTab('scripts')"><i class="fas fa-code"></i> Script (<span id="subTabScriptCount">0</span>)</button>
                    <button class="btn btn-ghost btn-sm" id="subBtnApks" onclick="switchAdminSubTab('apks')"><i class="fab fa-android"></i> Kho APK (<span id="subTabApkCount">0</span>)</button>
                    <button class="btn btn-ghost btn-sm" id="subBtnAppearance" onclick="switchAdminSubTab('appearance')"><i class="fas fa-palette"></i> Giao Diện, Update & Thanh Chạy</button>
                    <button class="btn btn-ghost btn-sm" id="subBtnMenuStyle" onclick="switchAdminSubTab('menustyle')"><i class="fas fa-window-restore"></i> Giao Diện Menu Script</button>
                    <button class="btn btn-ghost btn-sm" id="subBtnTasks" onclick="switchAdminSubTab('tasks')"><i class="fas fa-sliders-h"></i> Nhiệm Vụ & Discord</button>
                    <button class="btn btn-ghost btn-sm" id="subBtnContacts" onclick="switchAdminSubTab('contacts')"><i class="fas fa-address-book"></i> Liên Hệ</button>
                </div>

                <div id="adminSubKeys">
                    <div class="admin-key-grid" style="display:grid; grid-template-columns: 1.25fr 0.85fr 0.85fr 0.75fr 1fr auto; gap:8px; margin-bottom:14px;">
                        <input type="text" class="input-field mono" id="adminCustomKey" placeholder="Để trống tự tạo DUYAH-VNX-XXXXX... (29)">
                        <select class="select-field" id="adminKeyDuration">
                            <option value="2_hours">2 Giờ</option>
                            <option value="1_day">1 Ngày</option>
                            <option value="3_days">3 Ngày</option>
                            <option value="7_days">7 Ngày</option>
                            <option value="30_days">1 Tháng</option>
                            <option value="lifetime" selected>Vĩnh Viễn</option>
                        </select>
                        <select class="select-field" id="adminKeyDevices">
                            <option value="1">1 Máy</option>
                            <option value="2">2 Máy</option>
                            <option value="3">3 Máy</option>
                            <option value="unlimited" selected>Không Giới Hạn</option>
                        </select>
                        <select class="select-field" id="adminKeyMaxUses">
                            <option value="unlimited" selected>♾️ Lượt Dùng</option>
                            <option value="1">1 Lượt</option>
                            <option value="5">5 Lượt</option>
                            <option value="20">20 Lượt</option>
                        </select>
                        <input type="text" class="input-field" id="adminKeyNote" placeholder="Ghi chú">
                        <button class="btn btn-mint" onclick="adminCreateKey()"><i class="fas fa-plus"></i> Tạo Key</button>
                    </div>

                    <div style="background:var(--bg-input); border:1px solid rgba(0,242,254,0.22); border-radius:16px; padding:13px; margin-bottom:14px; display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:10px;">
                        <div style="display:flex; align-items:center; gap:8px; flex-wrap:wrap;">
                            <span style="font-size:0.78rem; font-weight:800; color:var(--cyber-cyan);">Tạo Hàng Loạt:</span>
                            <select class="select-field" id="bulkKeyCount" style="width:auto; padding:7px 12px; font-size:0.78rem;">
                                <option value="5">5 Key</option>
                                <option value="10" selected>10 Key</option>
                                <option value="20">20 Key</option>
                            </select>
                            <button class="btn btn-cyan btn-sm" onclick="adminCreateBulkKeys()">Tạo & Copy</button>
                        </div>
                        <div style="display:flex; gap:8px;">
                            <button class="btn btn-ghost btn-sm" onclick="exportSystemBackupJson()">Xuất JSON</button>
                            <label class="btn btn-ghost btn-sm" style="margin:0; cursor:pointer;">Nhập JSON<input type="file" accept=".json" style="display:none;" onchange="importSystemBackupJson(event)"></label>
                        </div>
                    </div>

                    <div style="display:flex; justify-content:space-between; gap:10px; flex-wrap:wrap; margin-bottom:12px;">
                        <div style="display:flex; gap:8px; flex:1; flex-wrap:wrap;">
                            <input type="text" class="input-field" id="adminSearchKey" style="max-width:260px;" placeholder="🔍 Tìm mã key, ghi chú..." oninput="renderAdminKeysTable()">
                            <select class="select-field" id="adminFilterKeyStatus" style="width:auto;" onchange="renderAdminKeysTable()">
                                <option value="ALL">Tất cả trạng thái</option>
                                <option value="unused">Chưa dùng</option>
                                <option value="used">Đã dùng</option>
                                <option value="banned">Đang bị Ban</option>
                            </select>
                        </div>
                        <button class="btn btn-danger btn-sm" onclick="adminDeleteAllKeys()">Xóa Tất Cả</button>
                    </div>

                    <div class="table-container">
                        <table>
                            <thead><tr><th>#</th><th>Key</th><th>Hạn</th><th>Còn Lại</th><th>Lượt</th><th>Trạng Thái</th><th>Ngày Tạo</th><th>Hành Động</th></tr></thead>
                            <tbody id="adminKeysBody"></tbody>
                        </table>
                    </div>
                </div>

                <div id="adminSubScripts" style="display:none;">
                    <div class="admin-apk-layout">
                        <div style="background:var(--bg-input); border:1px solid rgba(249,83,198,0.34); border-radius:18px; padding:16px;">
                            <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:12px;">
                                <div style="font-size:0.95rem; font-weight:800; color:var(--cyber-magenta);" id="scriptFormHeading">➕ Đăng Script Mới Lên Shop</div>
                                <button class="btn btn-ghost btn-sm" id="cancelEditScriptBtn" style="display:none;" onclick="resetScriptAdminForm()">Hủy Sửa</button>
                            </div>

                            <input type="hidden" id="editScriptFirebaseId">

                            <div style="margin-bottom:10px;">
                                <label class="cfg-label">Tên Script *</label>
                                <input type="text" class="input-field" id="scriptTitleInput" placeholder="VD: Redz Hub / Banana Hub / Kaitun V2">
                            </div>

                            <div class="cfg-grid-3">
                                <div>
                                    <label class="cfg-label">Danh Mục</label>
                                    <select class="select-field" id="scriptCategoryInput">
                                        <option value="Blox Fruits">Blox Fruits</option>
                                        <option value="Kaitun">Kaitun</option>
                                        <option value="Other Game">Other Game</option>
                                    </select>
                                </div>
                                <div>
                                    <label class="cfg-label">Phiên Bản</label>
                                    <input type="text" class="input-field" id="scriptVersionInput" placeholder="v3.5">
                                </div>
                                <div>
                                    <label class="cfg-label">Trạng Thái Hoạt Động</label>
                                    <select class="select-field" id="scriptStatusInput">
                                        <option value="active">🟢 Hoạt Động</option>
                                        <option value="new">✨ Mới Update</option>
                                        <option value="maint">🔴 Dừng Hoạt Động (Khóa lấy)</option>
                                    </select>
                                </div>
                            </div>

                            <div style="margin-bottom:10px;">
                                <label class="cfg-label">🖼️ Link Ảnh Bìa (Hỗ trợ i.ibb.co, imgur, drive, discord...)</label>
                                <input type="text" class="input-field" id="scriptThumbInput" placeholder="https://i.ibb.co/..." oninput="updateAdminImgPreview('scriptThumbInput', 'scriptThumbPreviewBox')">
                                <div class="img-preview-box" id="scriptThumbPreviewBox">Xem trước ảnh bìa Script</div>
                            </div>

                            <div style="margin-bottom:10px;">
                                <div style="display:flex; justify-content:space-between; align-items:center; gap:8px; margin-bottom:5px;">
                                    <label class="cfg-label" style="margin-bottom:0;" id="scriptMainLinkLabel">Dán Đoạn Code Lua *</label>
                                    <button type="button" class="btn btn-cyan btn-sm" style="padding:3px 9px; font-size:0.68rem;" onclick="checkDeadLinkStatus('scriptRawUrlInput', 'scriptLinkCheckBadge')"><i class="fas fa-stethoscope"></i> Kiểm Tra Link</button>
                                </div>
                                <div id="scriptLinkCheckBadge" style="font-size:0.72rem; margin-bottom:5px;"></div>
                                <textarea class="textarea-field mono" id="scriptRawUrlInput" style="min-height:110px; white-space:pre;" placeholder='repeat task.wait() until game:IsLoaded() and game:GetService("Players") and game.Players.LocalPlayer and game.Players.LocalPlayer:FindFirstChild("PlayerGui")&#10;getgenv().Key = ""&#10;getgenv().AutoLaunchWithKey = true&#10;loadstring(game:HttpGet("https://raw.githubusercontent.com/duyahvnx/bananahub/main/loader.lua", true))()'></textarea>
                            </div>

                            <div style="margin-bottom:12px;">
                                <label class="cfg-label">🎬 Link Video Review / Hướng Dẫn (YouTube / TikTok)</label>
                                <input type="text" class="input-field" id="scriptVideoUrlInput" placeholder="https://youtube.com/... hoặc https://tiktok.com/...">
                            </div>

                            <div style="margin-bottom:14px;">
                                <label class="cfg-label">Mô Tả Chi Tiết & Tính Năng (Hiển thị trong Tab Chi Tiết)</label>
                                <textarea class="textarea-field" id="scriptDescInput" placeholder="• Auto Farm Level, Boss, Sea Event&#10;• Hỗ trợ Key DUYAH-VNX-XXXXXXXXXXXXXXXXXXXXXXXXXXXXX..."></textarea>
                            </div>

                            <button class="btn btn-mint" style="width:100%; padding:14px;" onclick="saveScriptItemToFirebase()">
                                <i class="fas fa-cloud-upload-alt"></i> <span id="scriptSaveBtnText">ĐĂNG SCRIPT LÊN SHOP</span>
                            </button>
                        </div>

                        <div style="background:var(--bg-input); border:1px solid rgba(255,255,255,0.1); border-radius:18px; padding:16px;">
                            <div style="display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:8px; margin-bottom:12px;">
                                <div style="font-size:0.95rem; font-weight:800; color:var(--cyber-cyan);">📜 Danh Sách Script (Bấm nút để Dừng/Bật nhanh)</div>
                                <button class="btn btn-gold btn-sm" onclick="seedDefaultScriptsToFirebase()"><i class="fas fa-magic"></i> Nạp 2 Mẫu Mặc Định</button>
                            </div>
                            <div id="adminScriptsListContainer" style="max-height:680px; overflow-y:auto;"></div>
                        </div>
                    </div>
                </div>

                <div id="adminSubApks" style="display:none;">
                    <div class="admin-apk-layout">
                        <div style="background:var(--bg-input); border:1px solid rgba(0,242,254,0.25); border-radius:18px; padding:16px;">
                            <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:12px;">
                                <div style="font-size:0.95rem; font-weight:800; color:var(--cyber-cyan);" id="apkFormHeading">➕ Đăng File APK / Mod Mới</div>
                                <button class="btn btn-ghost btn-sm" id="cancelEditApkBtn" style="display:none;" onclick="resetApkAdminForm()">Hủy Sửa</button>
                            </div>
                            <input type="hidden" id="editApkFirebaseId">
                            <div style="margin-bottom:10px;"><label class="cfg-label">Tên File APK *</label><input type="text" class="input-field" id="apkTitleInput" placeholder="VD: Delta X Android"></div>
                            <div class="cfg-grid-3">
                                <div><label class="cfg-label">Phiên Bản</label><input type="text" class="input-field" id="apkVersionInput" placeholder="v2.652"></div>
                                <div><label class="cfg-label">Dung Lượng</label><input type="text" class="input-field" id="apkSizeInput" placeholder="145 MB"></div>
                                <div>
                                    <label class="cfg-label">Trạng Thái</label>
                                    <select class="select-field" id="apkStatusInput">
                                        <option value="active">🟢 Hoạt Động</option>
                                        <option value="maint">🔴 Dừng Hoạt Động</option>
                                    </select>
                                </div>
                            </div>
                            <div style="margin-bottom:10px;">
                                <label class="cfg-label">Danh Mục</label>
                                <select class="select-field" id="apkCategoryInput">
                                    <option value="Roblox Executor">Roblox Executor</option>
                                    <option value="Game Mod">Game Mod</option>
                                    <option value="Tool VIP">Tool VIP</option>
                                </select>
                            </div>
                            <div style="margin-bottom:10px;">
                                <label class="cfg-label">🖼️ Link Ảnh Bìa</label>
                                <input type="text" class="input-field" id="apkThumbInput" placeholder="https://i.ibb.co/..." oninput="updateAdminImgPreview('apkThumbInput', 'apkThumbPreviewBox')">
                                <div class="img-preview-box" id="apkThumbPreviewBox">Xem trước ảnh bìa APK</div>
                            </div>
                            <div style="margin-bottom:10px;"><div style="display:flex; justify-content:space-between; align-items:center; gap:8px; margin-bottom:5px;"><label class="cfg-label" style="margin-bottom:0;">🔗 Link Tải File APK Gốc *</label><button type="button" class="btn btn-cyan btn-sm" style="padding:3px 9px; font-size:0.68rem;" onclick="checkDeadLinkStatus('apkDirectUrlInput', 'apkLinkCheckBadge')"><i class="fas fa-stethoscope"></i> Kiểm Tra Link</button></div><div id="apkLinkCheckBadge" style="font-size:0.72rem; margin-bottom:5px;"></div><input type="text" class="input-field" id="apkDirectUrlInput" placeholder="https://..."></div>
                            <div style="margin-bottom:12px;"><label class="cfg-label">🎬 Link Video YouTube / TikTok</label><input type="text" class="input-field" id="apkVideoUrlInput" placeholder="https://..."></div>

                            <div style="background:rgba(255,190,11,0.08); border:1px solid rgba(255,190,11,0.28); border-radius:14px; padding:12px; margin-bottom:12px;">
                                <div class="switch-row" style="background:transparent; border:none; padding:0;">
                                    <div>
                                        <div style="font-size:0.84rem; font-weight:800; color:var(--sunset-gold);">Bật Vượt Link (Link4M / Rút Gọn) Trước Khi Tải?</div>
                                        <div style="font-size:0.72rem; color:var(--text-sub);">Tắt = Tải thẳng | Bật = Vượt Link4M hoặc đếm ngược</div>
                                    </div>
                                    <label class="switch">
                                        <input type="checkbox" id="apkRequireBypassInput" onchange="toggleApkBypassFields()">
                                        <span class="slider"></span>
                                    </label>
                                </div>
                                <div id="apkBypassConfigFields" style="display:none; margin-top:12px; padding-top:12px; border-top:1px dashed rgba(255,255,255,0.12);">
                                    <div class="cfg-grid-2" style="margin-bottom:8px;">
                                        <div>
                                            <label class="cfg-label">Kiểu Vượt Link</label>
                                            <select class="select-field" id="apkBypassModeInput" onchange="toggleApkBypassFields()">
                                                <option value="shortlink">Link4M / Link Rút Gọn</option>
                                                <option value="countdown">Đếm ngược trên Web</option>
                                            </select>
                                        </div>
                                        <div id="apkBypassWaitWrap" style="display:none;">
                                            <label class="cfg-label">Giây Đếm Ngược</label>
                                            <input type="number" class="input-field" id="apkBypassSecondsInput" value="20" min="5" max="180">
                                        </div>
                                    </div>
                                    <div id="apkShortlinkUrlWrap"><label class="cfg-label">Link Rút Gọn (Link4M, Yeumoney...)</label><input type="text" class="input-field" id="apkShortlinkUrlInput" placeholder="https://link4m.com/..."></div>
                                </div>
                            </div>

                            <div style="margin-bottom:14px;"><label class="cfg-label">Mô Tả Chi Tiết</label><textarea class="textarea-field" id="apkDescInput"></textarea></div>
                            <button class="btn btn-mint" style="width:100%; padding:14px;" onclick="saveApkToFirebase()"><i class="fas fa-cloud-upload-alt"></i> <span id="apkSaveBtnText">ĐĂNG FILE APK LÊN KHO</span></button>
                        </div>

                        <div style="background:var(--bg-input); border:1px solid rgba(255,255,255,0.1); border-radius:18px; padding:16px;">
                            <div style="font-size:0.95rem; font-weight:800; color:var(--sunset-gold); margin-bottom:12px;">📋 Danh Sách File APK Đã Đăng</div>
                            <div id="adminApksListContainer" style="max-height:660px; overflow-y:auto;"></div>
                        </div>
                    </div>
                </div>

                <div id="adminSubAppearance" style="display:none;">
                    <div style="background:var(--bg-input); border:1px solid rgba(0,242,254,0.45); border-radius:18px; padding:16px; margin-bottom:16px;">
                        <div style="display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:8px; margin-bottom:12px;">
                            <div style="font-size:0.95rem; font-weight:800; color:var(--cyber-cyan);">
                                🔔 Thông Báo Update / Cập Nhật Mới (Hiển Thị Cho Khách)
                            </div>
                            <button type="button" class="btn btn-cyan btn-sm" onclick="openUpdateChangelogModal(true)">
                                <i class="fas fa-eye"></i> Xem Thử Bảng Update
                            </button>
                        </div>
                        <div class="cfg-grid-2" style="margin-bottom:10px;">
                            <div class="switch-row">
                                <div>
                                    <div style="font-size:0.84rem; font-weight:800;">Hiển Thị Thanh Thông Báo Update</div>
                                    <div style="font-size:0.71rem; color:var(--text-sub);">Hiện thanh thông báo cập nhật ngay trên trang chủ</div>
                                </div>
                                <label class="switch">
                                    <input type="checkbox" id="cfgUpdateEnabled" checked>
                                    <span class="slider"></span>
                                </label>
                            </div>
                            <div class="switch-row">
                                <div>
                                    <div style="font-size:0.84rem; font-weight:800;">Tự Động Bật Popup Khi Có Update Mới</div>
                                    <div style="font-size:0.71rem; color:var(--text-sub);">Tự hiện 1 lần cho mỗi phiên bản mới khi khách vào web</div>
                                </div>
                                <label class="switch">
                                    <input type="checkbox" id="cfgUpdateAutoPopup" checked>
                                    <span class="slider"></span>
                                </label>
                            </div>
                        </div>
                        <div class="cfg-grid-3">
                            <div>
                                <label class="cfg-label">Phiên Bản Update</label>
                                <input type="text" class="input-field mono" id="cfgUpdateVersion" placeholder="v3.5">
                            </div>
                            <div>
                                <label class="cfg-label">Ngày Cập Nhật</label>
                                <input type="text" class="input-field" id="cfgUpdateDate" placeholder="08/12/2026">
                            </div>
                            <div>
                                <label class="cfg-label">Tiêu Đề Update</label>
                                <input type="text" class="input-field" id="cfgUpdateTitle" placeholder="Cập Nhật Hệ Thống Mới Nhất">
                            </div>
                        </div>
                        <div>
                            <label class="cfg-label">Nội Dung Chi Tiết Update / Changelog (Xuống dòng tự động)</label>
                            <textarea class="textarea-field" id="cfgUpdateContent" style="min-height:92px;" placeholder="• Nâng cấp mã Key chuẩn DUYAH-VNX-XXXXXXXXXXXXXXXXXXXXXXXXXXXXX (29 ký tự)&#10;• Cập nhật Script Auto Farm & Kaitun mới nhất&#10;• Tối ưu tốc độ tải web và sửa lỗi hiển thị"></textarea>
                        </div>
                    </div>

                    <div style="background:var(--bg-input); border:1px solid rgba(29,155,240,0.4); border-radius:18px; padding:16px; margin-bottom:16px;">
                        <div style="font-size:0.95rem; font-weight:800; color:#7dd3fc; margin-bottom:12px;">
                            🏷️ Tên Web, Các Loại Tick Xác Minh, Avatar Web & Logo Link Web (Favicon)
                        </div>
                        <div class="cfg-grid-2">
                            <div>
                                <label class="cfg-label">Tên Web Hiển Thị</label>
                                <input type="text" class="input-field" id="cfgSiteNameInput" placeholder="DuyAh VNX">
                            </div>
                            <div>
                                <label class="cfg-label">Dòng Phụ Dưới Tên Web</label>
                                <input type="text" class="input-field" id="cfgSiteSubInput" placeholder="Script Hub • Auto Key • APK Store">
                            </div>
                        </div>
                        <div class="cfg-grid-2">
                            <div>
                                <label class="cfg-label">🖼️ Link Logo Avatar Web (Header)</label>
                                <input type="text" class="input-field mono" id="cfgSiteAvatarUrlInput" placeholder="https://i.ibb.co/...">
                            </div>
                            <div>
                                <label class="cfg-label">🔗 Link Logo Trên Tab / Link Web (Favicon)</label>
                                <input type="text" class="input-field mono" id="cfgSiteFaviconUrlInput" placeholder="Để trống = dùng chung Logo Avatar Web">
                            </div>
                        </div>
                        <div class="cfg-grid-2" style="margin-bottom:10px;">
                            <div>
                                <label class="cfg-label">🏅 Chọn Kiểu Tick Xanh / Tick Vàng / Huy Hiệu</label>
                                <select class="select-field" id="cfgVerifiedBadgeStyle" onchange="previewBadgeStyleLive()">
                                    <option value="blue_star">🔵 Tick Xanh Sao 12 Cánh (Chuẩn)</option>
                                    <option value="gold_star">🟡 Tick Vàng Sao 12 Cánh (VIP Gold)</option>
                                    <option value="gold_crown">👑 Vương Miện Vàng (Creator / Admin)</option>
                                    <option value="cyan_shield">🛡️ Khiên Xanh Cyan (Verified Hub)</option>
                                    <option value="purple_vip">💜 Huy Hiệu Tím VIP (Exclusive)</option>
                                    <option value="mint_check">💚 Tick Tròn Xanh Mint (Official)</option>
                                </select>
                            </div>
                            <div style="display:flex; align-items:flex-end;">
                                <div class="switch-row" style="width:100%;">
                                    <div>
                                        <div style="font-size:0.84rem; font-weight:800;">Bật Huy Hiệu Cạnh Tên Web</div>
                                        <div style="font-size:0.71rem; color:var(--text-sub);">Ẩn/hiện tick xanh, tick vàng hoặc vương miện</div>
                                    </div>
                                    <label class="switch">
                                        <input type="checkbox" id="cfgShowVerifiedTick" checked onchange="previewBadgeStyleLive()">
                                        <span class="slider"></span>
                                    </label>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div style="background:var(--bg-input); border:1px solid rgba(249,83,198,0.3); border-radius:18px; padding:16px; margin-bottom:16px;">
                        <div style="font-size:0.95rem; font-weight:800; color:var(--cyber-magenta); margin-bottom:12px;">
                            📢 Thanh Thông Báo Chạy Chữ & Màu Chữ
                        </div>
                        <div class="switch-row" style="margin-bottom:12px;">
                            <div>
                                <div style="font-size:0.84rem; font-weight:800;">Hiển Thị Thanh Chạy Chữ</div>
                                <div style="font-size:0.72rem; color:var(--text-sub);">Bật/tắt thanh thông báo trên cùng màn hình của tất cả khách</div>
                            </div>
                            <label class="switch">
                                <input type="checkbox" id="cfgMarqueeEnabled" checked>
                                <span class="slider"></span>
                            </label>
                        </div>
                        <div style="margin-bottom:10px;">
                            <label class="cfg-label">Nội Dung Chữ Chạy</label>
                            <input type="text" class="input-field" id="cfgAnnouncementText" placeholder="Nhập thông báo chạy ngang màn hình...">
                        </div>
                        <div class="cfg-grid-3">
                            <div>
                                <label class="cfg-label">Nhãn Góc Trái</label>
                                <input type="text" class="input-field" id="cfgMarqueeBadge" placeholder="Thông Báo">
                            </div>
                            <div>
                                <label class="cfg-label">Tốc Độ Chạy (Giây / Vòng)</label>
                                <input type="number" class="input-field" id="cfgMarqueeSpeed" value="24" min="8" max="60">
                            </div>
                            <div>
                                <label class="cfg-label">Kiểu Màu Chữ Thanh Chạy</label>
                                <select class="select-field" id="cfgMarqueeStyle">
                                    <option value="white">Trắng Sáng Rõ Nét</option>
                                    <option value="gold">Vàng Sunset Nổi Bật</option>
                                    <option value="cyan">Xanh Cyber Neon</option>
                                    <option value="mint">Xanh Mint Phát Sáng</option>
                                </select>
                            </div>
                        </div>
                        <div class="cfg-grid-2" style="margin-top:6px;">
                            <div>
                                <label class="cfg-label">Màu Chữ Tiêu Đề / Tên Web / Tên Script</label>
                                <div style="display:flex; gap:6px; align-items:center;">
                                    <input type="color" id="cfgHeadingColorPicker" value="#ffffff" style="width:42px; height:38px; border:none; background:transparent; cursor:pointer;" oninput="syncSpecificTextColor('heading', this.value)">
                                    <input type="text" class="input-field mono" id="cfgHeadingColorHex" value="#ffffff" oninput="syncSpecificTextColor('heading', this.value)">
                                </div>
                            </div>
                            <div>
                                <label class="cfg-label">Màu Chữ Các Tab (Kho Script, Lấy Key, APK, Danh Mục)</label>
                                <div style="display:flex; gap:6px; align-items:center;">
                                    <input type="color" id="cfgTabColorPicker" value="#ffffff" style="width:42px; height:38px; border:none; background:transparent; cursor:pointer;" oninput="syncSpecificTextColor('tab', this.value)">
                                    <input type="text" class="input-field mono" id="cfgTabColorHex" value="#ffffff" oninput="syncSpecificTextColor('tab', this.value)">
                                </div>
                            </div>
                        </div>
                        <div class="cfg-grid-2">
                            <div>
                                <label class="cfg-label">Màu Chữ Nội Dung Chính</label>
                                <div style="display:flex; gap:6px; align-items:center;">
                                    <input type="color" id="cfgTextColorPicker" value="#ffffff" style="width:42px; height:38px; border:none; background:transparent; cursor:pointer;" oninput="syncSpecificTextColor('main', this.value)">
                                    <input type="text" class="input-field mono" id="cfgTextColorHex" value="#ffffff" oninput="syncSpecificTextColor('main', this.value)">
                                </div>
                            </div>
                            <div>
                                <label class="cfg-label">Màu Chữ Phụ & Mô Tả Nhỏ</label>
                                <div style="display:flex; gap:6px; align-items:center;">
                                    <input type="color" id="cfgSubTextColorPicker" value="#e2d9ff" style="width:42px; height:38px; border:none; background:transparent; cursor:pointer;" oninput="syncSpecificTextColor('sub', this.value)">
                                    <input type="text" class="input-field mono" id="cfgSubTextColorHex" value="#e2d9ff" oninput="syncSpecificTextColor('sub', this.value)">
                                </div>
                            </div>
                        </div>
                    </div>

                    <div style="background:var(--bg-input); border:1px solid rgba(0,242,254,0.34); border-radius:18px; padding:16px; margin-bottom:16px;">
                        <div style="display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:8px; margin-bottom:6px;">
                            <div style="font-size:0.95rem; font-weight:800; color:var(--cyber-cyan);">
                                🌌 Ảnh Nền, Video Nền & Làm Trong Suốt Các Mục
                            </div>
                            <button class="btn btn-cyan btn-sm" onclick="applyGlassTransparentPreset()">
                                <i class="fas fa-droplet"></i> Trong Suốt Ngắm Nền
                            </button>
                        </div>
                        <div style="font-size:0.76rem; color:var(--text-sub); margin-bottom:12px;">
                            Giảm độ đậm các ô xuống khoảng <b>26% - 42%</b> để ảnh nền hoặc video nền hiển thị rõ ràng, kèm bóng đổ giúp chữ vẫn dễ đọc.
                        </div>

                        <div class="cfg-grid-2">
                            <div>
                                <label class="cfg-label">Chế Độ Nền Web</label>
                                <select class="select-field" id="cfgBgMode" onchange="toggleBgPreviewInput()">
                                    <option value="default">🌌 Nền Aurora Cyber Mặc Định</option>
                                    <option value="image">🖼️ Ảnh Nền Từ Link (JPG / PNG / GIF / WebP)</option>
                                    <option value="video">🎬 Video Nền Từ Link (.MP4 hoặc YouTube)</option>
                                </select>
                            </div>
                            <div>
                                <label class="cfg-label">Độ Tối Lớp Phủ Nền (<span id="bgOverlayValLabel">36%</span>)</label>
                                <input type="range" id="cfgBgOverlay" min="10" max="90" value="36" style="width:100%; margin-top:10px;" oninput="document.getElementById('bgOverlayValLabel').textContent = this.value + '%'; applyGlobalAppearance()">
                            </div>
                        </div>

                        <div class="cfg-grid-3">
                            <div>
                                <label class="cfg-label">Màu Khung Chính (Card)</label>
                                <div style="display:flex; gap:6px; align-items:center;">
                                    <input type="color" id="cfgCardColorPicker" value="#100b22" style="width:40px; height:38px; border:none; background:transparent; cursor:pointer;" oninput="syncBoxColorInputs('card', this.value)">
                                    <input type="text" class="input-field mono" id="cfgCardColorHex" value="#100b22" oninput="syncBoxColorInputs('card', this.value)">
                                </div>
                            </div>
                            <div>
                                <label class="cfg-label">Màu Ô Con / Input</label>
                                <div style="display:flex; gap:6px; align-items:center;">
                                    <input type="color" id="cfgInputColorPicker" value="#0b071c" style="width:40px; height:38px; border:none; background:transparent; cursor:pointer;" oninput="syncBoxColorInputs('input', this.value)">
                                    <input type="text" class="input-field mono" id="cfgInputColorHex" value="#0b071c" oninput="syncBoxColorInputs('input', this.value)">
                                </div>
                            </div>
                            <div>
                                <label class="cfg-label">Màu Viền Khung</label>
                                <div style="display:flex; gap:6px; align-items:center;">
                                    <input type="color" id="cfgBorderColorPicker" value="#f953c6" style="width:40px; height:38px; border:none; background:transparent; cursor:pointer;" oninput="syncBoxColorInputs('border', this.value)">
                                    <input type="text" class="input-field mono" id="cfgBorderColorHex" value="#f953c6" oninput="syncBoxColorInputs('border', this.value)">
                                </div>
                            </div>
                        </div>

                        <div class="cfg-grid-2">
                            <div>
                                <label class="cfg-label">Độ Đậm Ô Thẻ Lớn (<span id="cardOpacityValLabel">34%</span>)</label>
                                <input type="range" id="cfgCardOpacity" min="12" max="98" value="34" style="width:100%; margin-top:8px;" oninput="document.getElementById('cardOpacityValLabel').textContent = this.value + '%'; applyBoxThemeVariables(taskConfig.cardColor, taskConfig.inputColor, this.value, document.getElementById('cfgInputOpacity').value, taskConfig.borderColor)">
                            </div>
                            <div>
                                <label class="cfg-label">Độ Đậm Ô Con / Thẻ Item (<span id="inputOpacityValLabel">42%</span>)</label>
                                <input type="range" id="cfgInputOpacity" min="12" max="98" value="42" style="width:100%; margin-top:8px;" oninput="document.getElementById('inputOpacityValLabel').textContent = this.value + '%'; applyBoxThemeVariables(taskConfig.cardColor, taskConfig.inputColor, document.getElementById('cfgCardOpacity').value, this.value, taskConfig.borderColor)">
                            </div>
                        </div>

                        <div id="cfgBgUrlWrap" style="margin-bottom:10px;">
                            <label class="cfg-label" id="cfgBgUrlLabel">Dán Link Ảnh hoặc Link Video (.mp4 / YouTube)</label>
                            <input type="text" class="input-field" id="cfgBgUrl" placeholder="https://i.ibb.co/... hoặc https://.../video.mp4" oninput="previewBgUrlLive()">
                        </div>
                    </div>

                    <div style="background:var(--bg-input); border:1px solid rgba(0,245,160,0.34); border-radius:18px; padding:16px; margin-bottom:16px;">
                        <div style="font-size:0.95rem; font-weight:800; color:var(--neon-mint); margin-bottom:6px;">
                            🎵 Nhạc Nền Web (Tách Rời Hoàn Toàn Với Ảnh/Video Nền)
                        </div>
                        <div style="font-size:0.75rem; color:var(--text-sub); margin-bottom:12px;">
                            <b>Link Nền</b> chỉ dùng cho ảnh/video nền hiển thị; còn <b>Link Nhạc</b> dùng riêng để phát nhạc từ YouTube hoặc file .mp3/.mp4/.ogg.
                        </div>
                        <div class="switch-row" style="margin-bottom:10px;">
                            <div>
                                <div style="font-size:0.84rem; font-weight:800;">Tự Động Phát Nhạc Mặc Định Khi Vào Web</div>
                                <div style="font-size:0.71rem; color:var(--text-sub);">Nhạc tự chạy ngầm ngay khi mở trang</div>
                            </div>
                            <label class="switch">
                                <input type="checkbox" id="cfgMusicEnabled" checked>
                                <span class="slider"></span>
                            </label>
                        </div>
                        <div class="cfg-grid-2">
                            <div>
                                <label class="cfg-label">🎶 Link Nhạc (YouTube / .mp3 / .mp4 / .ogg)</label>
                                <input type="text" class="input-field mono" id="cfgMusicUrlInput" placeholder="https://youtube.com/watch?v=... hoặc https://.../nhac.mp3">
                            </div>
                            <div>
                                <label class="cfg-label">Tên Bài Nhạc Hiển Thị</label>
                                <input type="text" class="input-field" id="cfgMusicTitleInput" placeholder="VD: Chill Lo-Fi VNX">
                            </div>
                        </div>
                    </div>

                    <div style="background:var(--bg-input); border:1px solid rgba(255,59,107,0.42); border-radius:18px; padding:16px; margin-bottom:16px;">
                        <div style="font-size:0.95rem; font-weight:800; color:#ff9ab3; margin-bottom:10px;">
                            🚧 Chế Độ Bảo Trì Toàn Web (Maintenance Mode)
                        </div>
                        <div class="switch-row" style="margin-bottom:10px;">
                            <div>
                                <div style="font-size:0.84rem; font-weight:800;">Khóa Tạm Trang Khách Khi Đang Nâng Cấp</div>
                                <div style="font-size:0.71rem; color:var(--text-sub);">Khách truy cập sẽ thấy màn hình bảo trì; Admin vẫn bấm Đăng Nhập Admin vào được bình thường</div>
                            </div>
                            <label class="switch">
                                <input type="checkbox" id="cfgMaintenanceEnabled">
                                <span class="slider"></span>
                            </label>
                        </div>
                        <div>
                            <label class="cfg-label">Thông Báo Hiển Thị Khi Bảo Trì</label>
                            <input type="text" class="input-field" id="cfgMaintenanceMsgInput" placeholder="Hệ thống đang được cập nhật tính năng mới...">
                        </div>
                    </div>

                    <div style="background:var(--bg-input); border:1px solid rgba(255,190,11,0.34); border-radius:18px; padding:16px; margin-bottom:16px;">
                        <div style="font-size:0.95rem; font-weight:800; color:var(--sunset-gold); margin-bottom:12px;">
                            ✍️ Phông Chữ Phong Phú, Độ Mờ Kính (Blur), Bo Góc & Hiệu Ứng Viền/Hạt
                        </div>
                        <div class="cfg-grid-3">
                            <div>
                                <label class="cfg-label">Font Tiêu Đề</label>
                                <select class="select-field" id="cfgHeadingFontPreset" onchange="previewFontBlurFxLive()">
                                    <option value="modern">Hiện Đại Gọn (Be Vietnam Pro)</option>
                                    <option value="rounded">Bo Tròn Mềm Mại (Nunito)</option>
                                    <option value="tech">Công Nghệ / Code (JetBrains Mono)</option>
                                    <option value="cyber">Cyber / Neon (Orbitron)</option>
                                    <option value="serif">Sang Trọng / Cổ Điển (Playfair Display)</option>
                                    <option value="script">Nét Viết Tay Mềm (Pacifico)</option>
                                    <option value="decorative">Phá Cách / Trang Trí (Caveat)</option>
                                </select>
                            </div>
                            <div>
                                <label class="cfg-label">Font Thanh Chạy Chữ</label>
                                <select class="select-field" id="cfgMarqueeFontPreset" onchange="previewFontBlurFxLive()">
                                    <option value="modern">Hiện Đại Gọn (Be Vietnam Pro)</option>
                                    <option value="rounded">Bo Tròn Mềm Mại (Nunito)</option>
                                    <option value="tech">Công Nghệ / Code (JetBrains Mono)</option>
                                    <option value="cyber">Cyber / Neon (Orbitron)</option>
                                    <option value="serif">Sang Trọng / Cổ Điển (Playfair Display)</option>
                                    <option value="script">Nét Viết Tay Mềm (Pacifico)</option>
                                    <option value="decorative">Phá Cách / Trang Trí (Caveat)</option>
                                </select>
                            </div>
                            <div>
                                <label class="cfg-label">Font Nội Dung</label>
                                <select class="select-field" id="cfgBodyFontPreset" onchange="previewFontBlurFxLive()">
                                    <option value="modern">Hiện Đại Gọn (Be Vietnam Pro)</option>
                                    <option value="rounded">Bo Tròn Mềm Mại (Nunito)</option>
                                    <option value="tech">Công Nghệ / Code (JetBrains Mono)</option>
                                    <option value="serif">Sang Trọng / Cổ Điển (Playfair Display)</option>
                                </select>
                            </div>
                        </div>
                        <div class="cfg-grid-2">
                            <div>
                                <label class="cfg-label">Độ Mờ Kính Blur (<span id="glassBlurValLabel">14px</span>)</label>
                                <input type="range" id="cfgGlassBlur" min="0" max="36" value="14" style="width:100%; margin-top:8px;" oninput="document.getElementById('glassBlurValLabel').textContent = this.value + 'px'; previewFontBlurFxLive()">
                            </div>
                            <div>
                                <label class="cfg-label">Độ Bo Góc Khung Thẻ (<span id="cardRadiusValLabel">24px</span>)</label>
                                <input type="range" id="cfgCardRadius" min="8" max="36" value="24" style="width:100%; margin-top:8px;" oninput="document.getElementById('cardRadiusValLabel').textContent = this.value + 'px'; previewFontBlurFxLive()">
                            </div>
                        </div>
                        <div class="cfg-grid-2" style="margin-bottom:0;">
                            <div class="switch-row">
                                <div>
                                    <div style="font-size:0.82rem; font-weight:800;">Ánh Sáng Chạy Viền</div>
                                    <div style="font-size:0.69rem; color:var(--text-sub);">Viền gradient quanh khung & thẻ</div>
                                </div>
                                <label class="switch">
                                    <input type="checkbox" id="cfgBorderFxEnabled" checked onchange="previewFontBlurFxLive()">
                                    <span class="slider"></span>
                                </label>
                            </div>
                            <div class="switch-row">
                                <div>
                                    <div style="font-size:0.82rem; font-weight:800;">Hạt Bay & Nền Động</div>
                                    <div style="font-size:0.69rem; color:var(--text-sub);">Tắt nếu muốn nhẹ máy/đỡ tốn pin</div>
                                </div>
                                <label class="switch">
                                    <input type="checkbox" id="cfgParticlesFxEnabled" checked onchange="previewFontBlurFxLive()">
                                    <span class="slider"></span>
                                </label>
                            </div>
                        </div>
                    </div>

                    <button class="btn btn-mint" style="width:100%; padding:14px;" onclick="saveAppearanceToFirebase()">
                        <i class="fas fa-save"></i> LƯU GIAO DIỆN, UPDATE & ĐỒNG BỘ CHO TẤT CẢ MỌI NGƯỜI
                    </button>
                    <div id="appearanceSaveStatusMsg" style="display:none; margin-top:10px; text-align:center; font-size:0.84rem; font-weight:800;"></div>
                </div>

                <div id="adminSubMenuStyle" style="display:none;">
                    <div style="background:var(--bg-input); border:1px solid rgba(167,139,250,0.4); border-radius:18px; padding:16px; margin-bottom:16px;">
                        <div style="font-size:0.95rem; font-weight:800; color:#e9d5ff; margin-bottom:6px;">
                            🪟 Cấu Hình Giao Diện Menu Script (Đồng Bộ Cho Script)
                        </div>
                        <div style="font-size:0.76rem; color:var(--text-sub); margin-bottom:12px;">
                            Tùy chỉnh tên thương hiệu, link raw/hub, link video/ảnh nền menu và độ mờ nền để script đọc trực tiếp từ Firebase.
                        </div>

                        <div class="cfg-grid-2">
                            <div>
                                <label class="cfg-label">Tên Thương Hiệu Trên Menu</label>
                                <input type="text" class="input-field" id="cfgMenuBrandName" placeholder="DuyAh VNX">
                            </div>
                            <div>
                                <label class="cfg-label">Link Raw Hub / Script Chính</label>
                                <input type="text" class="input-field mono" id="cfgMenuHubUrl" placeholder="https://raw.githubusercontent.com/...">
                            </div>
                        </div>

                        <div class="cfg-grid-2">
                            <div>
                                <label class="cfg-label">Link Video (.mp4 / .webm / rbxassetid://) hoặc Ảnh Nền Menu</label>
                                <input type="text" class="input-field mono" id="cfgMenuBgUrl" placeholder="Để trống = dùng bảng màu hòa nhẹ dần">
                            </div>
                            <div>
                                <label class="cfg-label">Độ Tối Lớp Phủ Video Menu (<span id="menuVideoShadeLabel">44%</span>)</label>
                                <input type="range" id="cfgMenuVideoShade" min="15" max="85" value="44" style="width:100%; margin-top:10px;" oninput="document.getElementById('menuVideoShadeLabel').textContent = this.value + '%'">
                            </div>
                        </div>

                        <div class="cfg-grid-2">
                            <div>
                                <label class="cfg-label">Màu Nền Khung Menu Script</label>
                                <div style="display:flex; gap:6px; align-items:center;">
                                    <input type="color" id="cfgMenuBgColorPicker" value="#0e1222" style="width:42px; height:38px; border:none; background:transparent; cursor:pointer;" oninput="document.getElementById('cfgMenuBgColorHex').value = this.value">
                                    <input type="text" class="input-field mono" id="cfgMenuBgColorHex" value="#0e1222">
                                </div>
                            </div>
                            <div>
                                <label class="cfg-label">Màu Nhấn / Viền Menu Script</label>
                                <div style="display:flex; gap:6px; align-items:center;">
                                    <input type="color" id="cfgMenuAccentColorPicker" value="#38bdf8" style="width:42px; height:38px; border:none; background:transparent; cursor:pointer;" oninput="document.getElementById('cfgMenuAccentColorHex').value = this.value">
                                    <input type="text" class="input-field mono" id="cfgMenuAccentColorHex" value="#38bdf8">
                                </div>
                            </div>
                        </div>

                        <div class="cfg-grid-2">
                            <div>
                                <label class="cfg-label">Độ Trong Suốt Nền Bảng Màu Hòa (<span id="menuBlendTransLabel">24%</span>)</label>
                                <input type="range" id="cfgMenuBlendTrans" min="5" max="70" value="24" style="width:100%; margin-top:10px;" oninput="document.getElementById('menuBlendTransLabel').textContent = this.value + '%'">
                            </div>
                            <div class="switch-row" style="margin-top:4px;">
                                <div>
                                    <div style="font-size:0.82rem; font-weight:800;">Bảng Màu Hòa Nhẹ Dần</div>
                                    <div style="font-size:0.7rem; color:var(--text-sub);">Áp dụng khi không có link video nền</div>
                                </div>
                                <label class="switch">
                                    <input type="checkbox" id="cfgMenuEnableBlend" checked>
                                    <span class="slider"></span>
                                </label>
                            </div>
                        </div>
                    </div>

                    <button class="btn btn-mint" style="width:100%; padding:14px;" onclick="saveMenuStyleToFirebase()">
                        <i class="fas fa-save"></i> LƯU GIAO DIỆN MENU SCRIPT LÊN FIREBASE
                    </button>
                </div>

                <div id="adminSubTasks" style="display:none;">
                    <div style="background:var(--bg-input); border:1px solid rgba(0,242,254,0.25); border-radius:16px; padding:16px; margin-bottom:16px;">
                        <div class="cfg-grid-2">
                            <div>
                                <label class="cfg-label">Discord Webhook URL (Tự gửi log Key / Script / APK):</label>
                                <div style="display:flex; gap:8px;">
                                    <input type="text" class="input-field" id="cfgWebhookUrl">
                                    <button class="btn btn-gold btn-sm" onclick="testDiscordWebhook()">Test</button>
                                </div>
                            </div>
                            <div>
                                <label class="cfg-label">Link Raw Hub Mặc Định:</label>
                                <input type="text" class="input-field" id="cfgTargetHubUrl">
                            </div>
                        </div>
                        <div class="switch-row" style="margin-top:8px;">
                            <div>
                                <div style="font-size:0.82rem; font-weight:800;">Tự Động Bắn Log Về Discord Webhook</div>
                                <div style="font-size:0.7rem; color:var(--text-sub);">Thông báo khi tạo key, check key, đăng/sửa/xóa Script & APK hoặc báo lỗi</div>
                            </div>
                            <label class="switch">
                                <input type="checkbox" id="cfgWebhookNotifyEnabled" checked>
                                <span class="slider"></span>
                            </label>
                        </div>
                    </div>

                    <div style="background:var(--bg-input); border:1px solid rgba(255,255,255,0.14); border-radius:16px; padding:16px; margin-bottom:16px;">
                        <div style="display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:8px; margin-bottom:10px;">
                            <div style="font-size:0.86rem; font-weight:800; color:var(--sunset-gold);">➕ Thêm Nhiệm Vụ Lấy Key (Hỗ trợ Link4M, Yeumoney, TikTok, YouTube, Web khác...)</div>
                            <button type="button" class="btn btn-gold btn-sm" onclick="fillLink4mTaskPreset()"><i class="fas fa-link"></i> Điền Mẫu Link4M</button>
                        </div>
                        <div style="font-size:0.74rem; color:var(--text-sub); margin-bottom:10px; line-height:1.5;">
                            💡 <b>Cách gắn vượt Link4M:</b> Tạo link rút gọn trên Link4M (trỏ đích về chính trang web này hoặc trang cảm ơn), chọn loại <b>🔗 Vượt Link (Link4M / Rút gọn)</b> rồi bấm <b>Thêm</b> và <b>Lưu Cấu Hình</b>. Hệ thống sẽ tự kiểm tra tối thiểu <b>12 giây</b> khi khách vượt Link4M.
                        </div>
                        <div class="task-add-grid" style="display:grid; grid-template-columns: 1.1fr 1.3fr 185px auto; gap:8px;">
                            <input type="text" class="input-field" id="newTaskTitleInput" placeholder="VD: Vượt Link4M lấy Key">
                            <input type="text" class="input-field" id="newTaskUrlInput" placeholder="https://link4m.com/... hoặc https://...">
                            <select class="select-field" id="newTaskIconInput">
                                <option value="link4m">🔗 Vượt Link (Link4M / Rút gọn)</option>
                                <option value="globe">🌐 Truy Cập Web / Link Khác</option>
                                <option value="tiktok">🎵 Follow TikTok</option>
                                <option value="heart">❤️ Thả Tim Video</option>
                                <option value="comment">💬 Comment Video</option>
                                <option value="youtube">▶️ Đăng Ký YouTube</option>
                                <option value="users">👥 Tham Gia Zalo / Nhóm</option>
                                <option value="discord">💬 Tham Gia Discord</option>
                            </select>
                            <button class="btn btn-mint" onclick="addTaskToConfig()"><i class="fas fa-plus"></i> Thêm</button>
                        </div>
                    </div>

                    <div id="adminTaskEditorContainer" style="margin-bottom:16px;"></div>

                    <div class="cfg-grid-3">
                        <div>
                            <label class="cfg-label">⏳ Thời Hạn Key Free</label>
                            <select class="select-field" id="cfgFreeDuration">
                                <option value="2_hours">2 Giờ</option>
                                <option value="1_day" selected>1 Ngày</option>
                                <option value="3_days">3 Ngày</option>
                                <option value="7_days">7 Ngày</option>
                                <option value="lifetime">Vĩnh Viễn</option>
                            </select>
                        </div>
                        <div>
                            <label class="cfg-label">💻 Số Máy Tối Đa</label>
                            <select class="select-field" id="cfgFreeDevices">
                                <option value="1" selected>1 Máy</option>
                                <option value="2">2 Máy</option>
                                <option value="unlimited">Không Giới Hạn</option>
                            </select>
                        </div>
                        <div>
                            <label class="cfg-label">⏱️ Giây Đợi & Chống Spam (Phút)</label>
                            <div style="display:grid; grid-template-columns:1fr 1fr; gap:6px;">
                                <input type="number" class="input-field" id="cfgWaitSeconds" value="60" min="5" max="300">
                                <input type="number" class="input-field" id="cfgCooldownMinutes" value="30" min="0" max="1440">
                            </div>
                        </div>
                    </div>

                    <button class="btn btn-mint" style="width:100%; padding:14px;" onclick="saveTaskConfigToFirebase()">LƯU CẤU HÌNH NHIỆM VỤ & DISCORD</button>
                </div>

                <div id="adminSubContacts" style="display:none;">
                    <div style="background:var(--bg-input); border:1px solid rgba(0,242,254,0.28); border-radius:18px; padding:16px; margin-bottom:16px;">
                        <div style="font-size:0.92rem; font-weight:800; color:var(--cyber-cyan); margin-bottom:10px;">🔗 Thêm Kênh Liên Hệ</div>
                        <div class="task-add-grid" style="display:grid; grid-template-columns: 150px 1.2fr 1.5fr auto; gap:8px; margin-bottom:12px;">
                            <select class="select-field" id="newContactAppSelect">
                                <option value="tiktok">TikTok</option>
                                <option value="facebook">Facebook</option>
                                <option value="zalo">Zalo</option>
                                <option value="youtube">YouTube</option>
                            </select>
                            <input type="text" class="input-field" id="newContactLabelInput" placeholder="Nhãn hiển thị">
                            <input type="text" class="input-field" id="newContactUrlInput" placeholder="https://...">
                            <button class="btn btn-mint" onclick="addAdminContactItem()"><i class="fas fa-plus"></i> Thêm</button>
                        </div>
                        <div id="adminContactsListBox"></div>
                    </div>

                    <div class="cfg-grid-2">
                        <div><label class="cfg-label">📞 Thông Tin Liên Hệ</label><textarea class="textarea-field" id="cfgContactInfoText"></textarea></div>
                        <div><label class="cfg-label">🤝 Thông Tin Hợp Tác</label><textarea class="textarea-field" id="cfgPartnerInfoText"></textarea></div>
                    </div>

                    <button class="btn btn-mint" style="width:100%; padding:14px;" onclick="saveContactsAndPartnerToFirebase()">LƯU LIÊN HỆ & HỢP TÁC</button>
                </div>
            </div>
        </section>

        <footer class="site-dark-footer">
            <div class="footer-top-grid">
                <div>
                    <div class="footer-heading"><i class="fas fa-headset" style="color:var(--cyber-cyan);"></i> Liên Hệ <span id="footerBrandNameText">DuyAh VNX</span></div>
                    <div class="footer-copy" id="displayContactInfoText">Hỗ trợ người dùng & giải đáp thắc mắc về Key Script, Kho APK.</div>
                    <div class="contact-icons-row" id="footerContactIconsRow"></div>
                </div>
                <div>
                    <div class="footer-heading"><i class="fas fa-handshake" style="color:var(--sunset-gold);"></i> Hợp Tác & Đối Tác</div>
                    <div class="footer-copy" id="displayPartnerInfoText">Hợp tác truyền thông, chia sẻ nội dung và phát triển cộng đồng cùng DuyAh VNX.</div>
                </div>
            </div>
            <div class="footer-bottom-note">
                <span>© <span id="footerCopyrightBrandText">DuyAh VNX</span> • VIP Script & APK Store</span>
                <div style="display:flex; align-items:center; gap:10px; flex-wrap:wrap;">
                    <span>Key chuẩn: <strong class="mono" style="color:var(--neon-mint);">DUYAH-VNX-XXXXX... (29 ký tự)</strong></span>
                    <button class="footer-admin-trigger" id="footerAdminBtn" onclick="handleAdminTabClick()">
                        <i class="fas fa-shield-alt"></i> <span id="footerAdminLabel">Quản Trị</span>
                    </button>
                </div>
            </div>
        </footer>
    </div>

    <nav class="mobile-bottom-nav" id="mobileLiquidNav" aria-label="Menu điều hướng điện thoại">
        <div class="bottom-nav-grid" id="mobileLiquidGrid">
            <div class="mobile-liquid-pill" id="mobileLiquidPill"></div>
            <button class="bnav-item active" data-tab="scripts" id="bnavScripts" onclick="switchPublicTab('scripts')">
                <span class="bnav-badge" id="bnavScriptCount">0</span>
                <i class="fas fa-code"></i>
                <span>Kho Script</span>
            </button>
            <button class="bnav-item" data-tab="getkey" id="bnavGetKey" onclick="switchPublicTab('getkey')">
                <i class="fas fa-key"></i>
                <span>Lấy Key</span>
            </button>
            <button class="bnav-item" data-tab="apkstore" id="bnavApkStore" onclick="switchPublicTab('apkstore')">
                <span class="bnav-badge" id="bnavApkCount">0</span>
                <i class="fab fa-android"></i>
                <span>Kho APK</span>
            </button>
            <button class="bnav-item" data-tab="checkkey" id="bnavCheckKey" onclick="switchPublicTab('checkkey')">
                <i class="fas fa-search"></i>
                <span>Check Key</span>
            </button>
        </div>
    </nav>

    <div class="modal-backdrop" id="updateChangelogModal" onclick="if(event.target===this) closeUpdateChangelogModal()">
        <div class="modal-box">
            <div style="display:flex; align-items:center; justify-content:space-between; gap:10px; margin-bottom:8px;">
                <span class="badge badge-used" id="modalUpdateVersionBadge">UPDATE v3.5</span>
                <span id="modalUpdateDateText" style="font-size:0.75rem; color:var(--text-sub);"></span>
            </div>
            <h3 class="section-heading" id="modalUpdateTitleText" style="font-size:1.22rem;">🔔 Cập Nhật Hệ Thống Mới Nhất</h3>
            <div class="update-changelog-body" id="modalUpdateContentBody">• Nâng cấp mã Key chuẩn DUYAH-VNX-XXXXXXXXXXXXXXXXXXXXXXXXXXXXX (29 ký tự)
• Cập nhật Script Auto Farm & Kaitun mới nhất
• Tối ưu tốc độ tải web và sửa lỗi hiển thị</div>
            <div style="display:grid; grid-template-columns:1fr 1fr; gap:8px;">
                <button class="btn btn-gold" onclick="closeUpdateChangelogModal(); switchPublicTab('getkey');"><i class="fas fa-key"></i> Lấy Key Ngay</button>
                <button class="btn btn-mint" onclick="closeUpdateChangelogModal()"><i class="fas fa-check"></i> Đã Hiểu</button>
            </div>
        </div>
    </div>

    <div class="modal-backdrop" id="adminLoginModal" onclick="if(event.target===this) closeAdminModal()">
        <div class="modal-box">
            <h3 class="section-heading" style="text-align:center;">🔐 Đăng Nhập Quản Trị</h3>
            <input type="password" class="input-field" id="adminPassInput" placeholder="Nhập mật khẩu Admin..." style="margin:14px 0;" onkeydown="if(event.key==='Enter') submitAdminLogin()">
            <div style="display:flex; gap:10px;">
                <button class="btn btn-grad" style="flex:1;" onclick="submitAdminLogin()">Đăng Nhập</button>
                <button class="btn btn-ghost" style="flex:1;" onclick="closeAdminModal()">Đóng</button>
            </div>
        </div>
    </div>

    <div class="modal-backdrop" id="billPreviewModal" onclick="if(event.target===this) closeBillModal()">
        <div class="modal-box">
            <h3 class="section-heading" style="text-align:center;">🧾 Hóa Đơn License Key</h3>
            <div class="bill-ticket">
                <div style="background:#04020a; border:1px solid var(--neon-mint); border-radius:12px; padding:11px; text-align:center; margin-bottom:10px;">
                    <div style="font-size:0.66rem; color:var(--text-sub); text-transform:uppercase;">🔑 Mã License Key</div>
                    <div id="billModalKey" class="mono" style="font-size:0.94rem; font-weight:800; color:var(--neon-mint); margin-top:3px; word-break:break-all;">---</div>
                </div>
                <div class="bill-row"><span class="bill-label">📅 Ngày Tạo:</span><span class="bill-val" id="billModalCreated">---</span></div>
                <div class="bill-row"><span class="bill-label">⏳ Hết Hạn:</span><span class="bill-val" id="billModalExpires">---</span></div>
                <div class="bill-row"><span class="bill-label">⏱️ Gói:</span><span class="bill-val" style="color:var(--sunset-gold);" id="billModalDuration">---</span></div>
                <div class="bill-row"><span class="bill-label">⌛ Còn Lại:</span><span class="bill-val" style="color:var(--neon-mint);" id="billModalRemaining">---</span></div>
                <div class="bill-row"><span class="bill-label">🔢 Lượt Dùng:</span><span class="bill-val" style="color:var(--neon-mint);" id="billModalUses">---</span></div>
                <div class="bill-row"><span class="bill-label">💻 Thiết Bị:</span><span class="bill-val" style="color:var(--cyber-cyan);" id="billModalDevices">---</span></div>
                <div class="bill-row"><span class="bill-label">📊 Trạng Thái:</span><span class="bill-val" id="billModalStatus">---</span></div>
                <div class="bill-row"><span class="bill-label">👤 Ghi Chú:</span><span class="bill-val" id="billModalNote">---</span></div>
            </div>
            <div style="display:grid; grid-template-columns:1fr 1fr; gap:8px; margin-bottom:8px;">
                <button class="btn btn-mint" onclick="copyFormattedBillFromModal()"><i class="fas fa-receipt"></i> Copy Bill</button>
                <button class="btn btn-grad" onclick="copyOnlyKeyFromModal()"><i class="fas fa-key"></i> Copy Key</button>
            </div>
            <button class="btn btn-ghost" style="width:100%;" onclick="closeBillModal()">Đóng</button>
        </div>
    </div>

    <div class="toast" id="toastBox"><span id="toastText">Thông báo</span></div>

    <script>
        const firebaseConfig = {
            apiKey: "AIzaSyAOcavYOsOGgRnmfPKeojppLoP6hPYe6pI",
            authDomain: "shopcuttay.firebaseapp.com",
            databaseURL: "https://shopcuttay-default-rtdb.asia-southeast1.firebasedatabase.app",
            projectId: "shopcuttay",
            storageBucket: "shopcuttay.firebasestorage.app",
            messagingSenderId: "275809822981",
            appId: "1:275809822981:web:02e33ad2515eed78b32f6c"
        };
        firebase.initializeApp(firebaseConfig);
        const db = firebase.database();

        const ADMIN_PASSWORD = "DuyAhVNX";
        const DEFAULT_DISCORD_WEBHOOK = "https://discord.com/api/webhooks/1576288805374271711/uUGcHiYvqkKR2tFmCehtPb5t-DE6hrTvVwT9V7Ntl8gyyLYdI2UHtc9Ne7qZtlnkribn";
        const DEFAULT_HUB_URL = "https://raw.githubusercontent.com/duyahvnx/bananahub/main/loader.lua";
        const DEFAULT_THUMB = "https://i.ibb.co/vvqb2ZNJ/images-1.jpg";
        const SHORT_KEY_PREFIX = "DUYAH-VNX-";
        const SHORT_KEY_RANDOM_LEN = 29;
        const SHORT_KEY_CHARS = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789";
        const DEFAULT_LUA_TEMPLATE = 'repeat task.wait() until game:IsLoaded() and game:GetService("Players") and game.Players.LocalPlayer and game.Players.LocalPlayer:FindFirstChild("PlayerGui")\ngetgenv().Key = ""\ngetgenv().AutoLaunchWithKey = true\nloadstring(game:HttpGet("https://raw.githubusercontent.com/duyahvnx/bananahub/main/loader.lua", true))()';

        const DEFAULT_SCRIPTS_SEED = [
            {
                title: "DuyAh VNX • Script Auto Farm",
                category: "Blox Fruits",
                version: "v3.0",
                status: "active",
                thumbnail: DEFAULT_THUMB,
                link_type: "raw_code",
                raw_url: DEFAULT_LUA_TEMPLATE,
                video_url: "",
                copies: 0,
                desc: "• Chạy tự động farm cấp, boss và nhiệm vụ.\n• Dùng chung Key DUYAH-VNX-XXXXXXXXXXXXXXXXXXXXXXXXXXXXX (lấy ở mục Lấy Key Free)."
            },
            {
                title: "DuyAh VNX • Script Kaitun",
                category: "Kaitun",
                version: "v3.0",
                status: "new",
                thumbnail: DEFAULT_THUMB,
                link_type: "raw_code",
                raw_url: DEFAULT_LUA_TEMPLATE,
                video_url: "",
                copies: 0,
                desc: "• Tự động treo Kaitun liên tục, nhập Key 1 lần tự lưu load lần sau.\n• Dùng chung Key DUYAH-VNX-XXXXXXXXXXXXXXXXXXXXXXXXXXXXX."
            }
        ];

        const DEFAULT_TASKS = [
            { title: "Follow kênh TikTok DuyAh VNX", url: "https://www.tiktok.com/@duyahvnx", icon: "tiktok" },
            { title: "Thả tim & Comment video mới nhất", url: "https://www.tiktok.com/@duyahvnx", icon: "heart" },
            { title: "Đăng ký kênh YouTube DuyAh VNX", url: "https://www.youtube.com", icon: "youtube" }
        ];

        const DEFAULT_CONTACTS = [
            { app: "tiktok", label: "TikTok", url: "https://www.tiktok.com/@duyahvnx" },
            { app: "youtube", label: "YouTube", url: "https://www.youtube.com" },
            { app: "zalo", label: "Zalo", url: "https://zalo.me" }
        ];

        let taskConfig = {
            tasks: DEFAULT_TASKS, freeDuration: "1_day", freeDevices: "1", waitSeconds: 60, cooldownMinutes: 30,
            webhookUrl: DEFAULT_DISCORD_WEBHOOK, webhookNotifyEnabled: true, targetHubUrl: DEFAULT_HUB_URL,
            musicEnabled: true, musicUrl: "", musicTitle: "Nhạc Web",
            maintenanceEnabled: false, maintenanceMessage: "Hệ thống đang được cập nhật tính năng mới để phục vụ bạn tốt hơn. Vui lòng quay lại sau ít phút!",
            updateEnabled: true,
            updateAutoPopup: true,
            updateVersion: "v3.5",
            updateDate: "08/12/2026",
            updateTitle: "Cập Nhật Hệ Thống Mới Nhất",
            updateContent: "• Nâng cấp mã Key chuẩn DUYAH-VNX-XXXXXXXXXXXXXXXXXXXXXXXXXXXXX (29 ký tự)\n• Cập nhật Script Auto Farm & Kaitun mới nhất\n• Tối ưu tốc độ tải web và sửa lỗi hiển thị",
            siteName: "DuyAh VNX", siteSub: "Script Hub • Auto Key • APK Store",
            siteAvatarUrl: DEFAULT_THUMB, siteFaviconUrl: "", showVerifiedTick: true, verifiedBadgeStyle: "blue_star",
            announcement: "⚡ DuyAh VNX • VIP Store: Kho Script tổng hợp, Hệ thống Get Key DUYAH-VNX-XXXXXXXXXXXXXXXXXXXXXXXXXXXXX tự động & Kho File APK Mod mới nhất!",
            marqueeEnabled: true, marqueeBadge: "Thông Báo", marqueeSpeed: 24, marqueeStyle: "white",
            textColor: "#ffffff", headingColor: "#ffffff", tabColor: "#ffffff", subTextColor: "#e2d9ff",
            cardColor: "#100b22", inputColor: "#0b071c", borderColor: "#f953c6",
            cardOpacity: 34, inputOpacity: 42,
            bgMode: "default", bgUrl: "", bgOverlay: 36,
            headingFont: "modern", marqueeFont: "modern", bodyFont: "modern", glassBlur: 14, cardRadius: 24,
            borderFxEnabled: true, particlesFxEnabled: true,
            menuBrandName: "DuyAh VNX", menuHubUrl: DEFAULT_HUB_URL, menuBgUrl: "",
            menuBgColor: "#0e1222", menuAccentColor: "#38bdf8",
            menuVideoShade: 44, menuBlendTrans: 24, menuEnableBlend: true,
            contacts: DEFAULT_CONTACTS.slice(), contactInfo: "", partnerInfo: ""
        };

        let isAdminLogged = false, allKeys = [], allApks = [], allScripts = [];
        let draftTasks = [], draftContacts = [], taskProgress = {}, timerInterval = null, timerStarted = false;
        let latestRewardKeyObj = null, activeBillKeyObj = null, currentApkCatFilter = "ALL", currentScriptCatFilter = "ALL";
        let detailCountdownTimer = null, previousPublicTab = "scripts", activeMusicUrlLoaded = "";

        function applyUpdateNoticeUI() {
            const banner = document.getElementById("publicUpdateBanner");
            const mobileBtn = document.getElementById("mobileUpdateBtn");
            const enabled = taskConfig.updateEnabled !== false;
            const ver = (taskConfig.updateVersion || "v3.5").trim();
            const dt = (taskConfig.updateDate || "").trim();
            const title = (taskConfig.updateTitle || "Cập Nhật Hệ Thống Mới Nhất").trim();
            const content = (taskConfig.updateContent || "• Cập nhật tính năng mới.").trim();

            if (banner) banner.style.display = enabled ? "flex" : "none";
            if (mobileBtn) mobileBtn.style.display = enabled ? "inline-flex" : "none";

            const vBadge = document.getElementById("publicUpdateVersionBadge");
            const tText = document.getElementById("publicUpdateTitleText");
            const dText = document.getElementById("publicUpdateDateText");
            const sPrev = document.getElementById("publicUpdateShortPreview");

            if (vBadge) vBadge.textContent = "UPDATE " + ver;
            if (tText) tText.textContent = title;
            if (dText) dText.textContent = dt ? ("• " + dt) : "";
            if (sPrev) sPrev.textContent = content.split("\n")[0].replace(/^[•\-*]\s*/, "");

            const mvBadge = document.getElementById("modalUpdateVersionBadge");
            const mdText = document.getElementById("modalUpdateDateText");
            const mtText = document.getElementById("modalUpdateTitleText");
            const mcBody = document.getElementById("modalUpdateContentBody");

            if (mvBadge) mvBadge.textContent = "UPDATE " + ver;
            if (mdText) mdText.textContent = dt;
            if (mtText) mtText.textContent = "🔔 " + title;
            if (mcBody) mcBody.textContent = content;

            if (enabled && taskConfig.updateAutoPopup !== false && !isAdminLogged) {
                const seenKey = "duyah_seen_update_" + ver + "_" + title;
                if (!localStorage.getItem(seenKey)) {
                    localStorage.setItem(seenKey, "1");
                    setTimeout(() => openUpdateChangelogModal(false), 600);
                }
            }
        }

        function openUpdateChangelogModal(manualClick) {
            if (manualClick) applyUpdateNoticeUI();
            const modal = document.getElementById("updateChangelogModal");
            if (modal) modal.style.display = "flex";
        }

        function closeUpdateChangelogModal() {
            const modal = document.getElementById("updateChangelogModal");
            if (modal) modal.style.display = "none";
        }

        async function getClientTelemetry() {
            const ua = navigator.userAgent || "";
            let device = "PC / Desktop";
            if (/Android/i.test(ua)) device = "Android";
            else if (/iPhone|iPad|iPod/i.test(ua)) device = "iOS (iPhone/iPad)";
            else if (/Windows/i.test(ua)) device = "Windows PC";
            else if (/Mac/i.test(ua)) device = "macOS";

            let browser = "Browser";
            if (/Edg/i.test(ua)) browser = "Edge";
            else if (/Chrome/i.test(ua)) browser = "Chrome";
            else if (/Safari/i.test(ua)) browser = "Safari";
            else if (/Firefox/i.test(ua)) browser = "Firefox";

            const tz = Intl.DateTimeFormat().resolvedOptions().timeZone || "Unknown";
            const resStr = `${window.screen.width}x${window.screen.height}`;
            let locationStr = `Múi giờ: ${tz}`;
            let ipStr = "Ẩn";

            try {
                const controller = new AbortController();
                const tid = setTimeout(() => controller.abort(), 3000);
                const r = await fetch("https://ipwho.is/", { signal: controller.signal });
                clearTimeout(tid);
                const g = await r.json();
                if (g && g.success) {
                    const parts = [g.city, g.region, g.country].filter(Boolean);
                    if (parts.length) locationStr = parts.join(", ");
                    if (g.ip) ipStr = g.ip;
                }
            } catch (e) {}

            return {
                device: `${device} (${browser} • ${resStr})`,
                location: locationStr,
                ip: ipStr
            };
        }

        async function sendDiscordKeyLog(title, description, colorHex = 0x00f2fe, extraFields = []) {
            if (taskConfig.webhookNotifyEnabled === false) return;
            const url = (taskConfig.webhookUrl || DEFAULT_DISCORD_WEBHOOK || "").trim();
            if (!url.startsWith("https://discord.com/api/webhooks/")) return;
            const info = await getClientTelemetry();
            const fields = [
                ...extraFields,
                { name: "📱 Thiết Bị", value: info.device, inline: true },
                { name: "📍 Khu Vực", value: `${info.location} (IP: \`${info.ip}\`)`, inline: true }
            ];
            fetch(url, {
                method: "POST",
                headers: { "Content-Type": "application/json" },
                body: JSON.stringify({
                    embeds: [{
                        title: title,
                        description: description,
                        color: colorHex,
                        fields: fields,
                        footer: { text: (taskConfig.siteName || "DuyAh VNX") + " • Key Log" },
                        timestamp: new Date().toISOString()
                    }]
                })
            }).catch(() => {});
        }

        function validHexOr(val, fb) {
            const s = String(val || "").trim();
            return /^#[0-9a-fA-F]{6}$/.test(s) ? s : fb;
        }

        function normalizeImgUrl(raw) {
            let s = String(raw || "").trim();
            if (!s) return "";
            const imgTag = s.match(/src=["']([^"']+)["']/i);
            if (imgTag && imgTag[1]) s = imgTag[1].trim();
            const bbTag = s.match(/\[img\](.*?)\[\/img\]/i);
            if (bbTag && bbTag[1]) s = bbTag[1].trim();
            if (/^data:image\//i.test(s)) return s;
            if (!/^https?:\/\//i.test(s) && s.includes(".")) s = "https://" + s;
            const gDrive = s.match(/drive\.google\.com\/(?:file\/d\/|open\?id=|uc\?id=)([a-zA-Z0-9_-]+)/i);
            if (gDrive && gDrive[1]) return `https://lh3.googleusercontent.com/d/${gDrive[1]}=s1200`;
            const imgurPage = s.match(/^https?:\/\/(?:www\.)?imgur\.com\/([a-zA-Z0-9]{5,10})$/i);
            if (imgurPage && imgurPage[1]) return `https://i.imgur.com/${imgurPage[1]}.jpg`;
            return s;
        }

        function updateAdminImgPreview(inputId, boxId) {
            const inp = document.getElementById(inputId);
            const box = document.getElementById(boxId);
            if (!inp || !box) return;
            const url = normalizeImgUrl(inp.value);
            if (!url) {
                box.innerHTML = boxId.includes("script") ? "Xem trước ảnh bìa Script" : "Xem trước ảnh bìa APK";
                return;
            }
            box.innerHTML = `<img src="${url}" referrerpolicy="no-referrer" onerror="this.parentElement.innerHTML='Không tải được ảnh xem trước'" alt="Preview">`;
        }

        function parseVideoLinkInfo(url) {
            if (!url || typeof url !== "string") return null;
            const c = url.trim();
            if (!c) return null;
            const yt = c.match(/(?:youtube\.com\/(?:watch\?v=|shorts\/|embed\/)|youtu\.be\/)([a-zA-Z0-9_-]{11})/);
            if (yt && yt[1]) return { platform: "youtube", id: yt[1], url: c };
            if (/tiktok\.com/i.test(c)) return { platform: "tiktok", url: c };
            return { platform: "other", url: c };
        }

        function renderBadgeHtmlByStyle(styleKey) {
            const starSvg = (fillHex) => `
                <svg viewBox="0 0 24 24" aria-hidden="true">
                    <path fill="${fillHex}" d="M22.25 12c0-1.43-.88-2.67-2.19-3.34.46-1.39.2-2.9-.81-3.91s-2.52-1.27-3.91-.81c-.66-1.31-1.91-2.19-3.34-2.19s-2.67.88-3.33 2.19c-1.4-.46-2.91-.2-3.92.81s-1.26 2.52-.8 3.91c-1.31.67-2.2 1.91-2.2 3.34s.89 2.67 2.2 3.34c-.46 1.39-.21 2.9.8 3.91s2.52 1.26 3.91.81c.67 1.31 1.91 2.19 3.34 2.19s2.68-.88 3.34-2.19c1.39.45 2.9.2 3.91-.81s1.27-2.52.81-3.91c1.31-.67 2.19-1.91 2.19-3.34z"/>
                    <path fill="#FFFFFF" d="M10.66 15.82l-3.28-3.28 1.41-1.41 1.87 1.87 4.7-4.7 1.41 1.41z"/>
                </svg>`;
            switch (styleKey) {
                case "gold_star":
                    return `<span class="verified-badge-wrap badge-style-gold_star" title="Tick Vàng VIP">${starSvg("#F59E0B")}</span>`;
                case "gold_crown":
                    return `<span class="verified-badge-wrap badge-style-gold_crown" title="Vương Miện Vàng"><i class="fas fa-crown"></i></span>`;
                case "cyan_shield":
                    return `<span class="verified-badge-wrap badge-style-cyan_shield" title="Khiên Xanh Xác Minh"><i class="fas fa-shield-check"></i></span>`;
                case "purple_vip":
                    return `<span class="verified-badge-wrap badge-style-purple_vip" title="Huy Hiệu Tím VIP"><i class="fas fa-gem"></i></span>`;
                case "mint_check":
                    return `<span class="verified-badge-wrap badge-style-mint_check" title="Tick Xanh Mint"><i class="fas fa-check"></i></span>`;
                case "blue_star":
                default:
                    return `<span class="verified-badge-wrap badge-style-blue_star" title="Tick Xanh Xác Minh">${starSvg("#1D9BF0")}</span>`;
            }
        }

        function applyBrandingAndFavicon() {
            const sName = (taskConfig.siteName || "DuyAh VNX").trim();
            const sSub = (taskConfig.siteSub || "Script Hub • Auto Key • APK Store").trim();
            const avtUrl = normalizeImgUrl(taskConfig.siteAvatarUrl) || DEFAULT_THUMB;
            const favUrl = normalizeImgUrl(taskConfig.siteFaviconUrl) || avtUrl;
            const showTick = taskConfig.showVerifiedTick !== false;
            const badgeStyle = taskConfig.verifiedBadgeStyle || "blue_star";

            const nameEl = document.getElementById("headerBrandNameText");
            const subEl = document.getElementById("headerBrandSubText");
            const avtEl = document.getElementById("headerBrandAvatarImg");
            const badgeSlot = document.getElementById("headerVerifiedBadgeSlot");
            const favEl = document.getElementById("dynamicFavicon");
            const titleEl = document.getElementById("pageDocumentTitle");
            const fBrandEl = document.getElementById("footerBrandNameText");
            const fCopyEl = document.getElementById("footerCopyrightBrandText");

            if (nameEl) nameEl.textContent = sName;
            if (subEl) subEl.textContent = sSub;
            if (avtEl) avtEl.src = avtUrl;
            if (badgeSlot) {
                badgeSlot.style.display = showTick ? "inline-flex" : "none";
                badgeSlot.innerHTML = showTick ? renderBadgeHtmlByStyle(badgeStyle) : "";
            }
            if (favEl) favEl.href = favUrl;
            if (titleEl) titleEl.textContent = sName + " • VIP Script & APK Store";
            if (fBrandEl) fBrandEl.textContent = sName;
            if (fCopyEl) fCopyEl.textContent = sName;
        }

        function previewBadgeStyleLive() {
            const sel = document.getElementById("cfgVerifiedBadgeStyle");
            const sw = document.getElementById("cfgShowVerifiedTick");
            if (sel) taskConfig.verifiedBadgeStyle = sel.value;
            if (sw) taskConfig.showVerifiedTick = !!sw.checked;
            applyBrandingAndFavicon();
        }

        function toggleWallpaperPeekMode() {
            const active = document.body.classList.toggle("view-wallpaper-mode");
            const icon = document.getElementById("wallpaperPeekIcon");
            const text = document.getElementById("wallpaperPeekText");
            if (icon) icon.className = active ? "fas fa-eye-slash" : "fas fa-eye";
            if (text) text.textContent = active ? "Hiện Mục" : "Ngắm Nền";
        }

        function applyTextColorTheme(mainHex, headingHex, tabHex, subHex) {
            const root = document.documentElement;
            root.style.setProperty("--text-main", validHexOr(mainHex, "#ffffff"));
            root.style.setProperty("--text-heading", validHexOr(headingHex, validHexOr(mainHex, "#ffffff")));
            root.style.setProperty("--text-tab", validHexOr(tabHex, validHexOr(mainHex, "#ffffff")));
            root.style.setProperty("--text-sub", validHexOr(subHex, "#e2d9ff"));
        }

        function syncSpecificTextColor(kind, val) {
            const s = String(val || "").trim();
            if (!/^#[0-9a-fA-F]{6}$/.test(s)) return;
            if (kind === "main") {
                document.getElementById("cfgTextColorPicker").value = s;
                document.getElementById("cfgTextColorHex").value = s;
                taskConfig.textColor = s;
            } else if (kind === "heading") {
                document.getElementById("cfgHeadingColorPicker").value = s;
                document.getElementById("cfgHeadingColorHex").value = s;
                taskConfig.headingColor = s;
            } else if (kind === "tab") {
                document.getElementById("cfgTabColorPicker").value = s;
                document.getElementById("cfgTabColorHex").value = s;
                taskConfig.tabColor = s;
            } else if (kind === "sub") {
                document.getElementById("cfgSubTextColorPicker").value = s;
                document.getElementById("cfgSubTextColorHex").value = s;
                taskConfig.subTextColor = s;
            }
            applyTextColorTheme(taskConfig.textColor, taskConfig.headingColor, taskConfig.tabColor, taskConfig.subTextColor);
        }

        function hexToRgbTuple(hex, fallback) {
            const m = String(hex || "").trim().match(/^#?([0-9a-fA-F]{6})$/);
            if (!m) return fallback;
            const n = parseInt(m[1], 16);
            return [(n >> 16) & 255, (n >> 8) & 255, n & 255];
        }

        function syncBoxColorInputs(kind, val) {
            const s = String(val || "").trim();
            if (!/^#[0-9a-fA-F]{6}$/.test(s)) return;
            if (kind === "card") {
                document.getElementById("cfgCardColorPicker").value = s;
                document.getElementById("cfgCardColorHex").value = s;
                taskConfig.cardColor = s;
            } else if (kind === "input") {
                document.getElementById("cfgInputColorPicker").value = s;
                document.getElementById("cfgInputColorHex").value = s;
                taskConfig.inputColor = s;
            } else if (kind === "border") {
                document.getElementById("cfgBorderColorPicker").value = s;
                document.getElementById("cfgBorderColorHex").value = s;
                taskConfig.borderColor = s;
            }
            applyBoxThemeVariables(taskConfig.cardColor, taskConfig.inputColor, taskConfig.cardOpacity, taskConfig.inputOpacity, taskConfig.borderColor);
        }

        function applyBoxThemeVariables(cardHex, inputHex, cardOpPct, inputOpPct, borderHex) {
            const [cr, cg, cb] = hexToRgbTuple(cardHex, [16, 11, 34]);
            const [ir, ig, ib] = hexToRgbTuple(inputHex, [11, 7, 28]);
            const [br, bg, bb] = hexToRgbTuple(borderHex, [249, 83, 198]);
            const cAlpha = Math.max(0.12, Math.min(0.99, (parseInt(cardOpPct) || 34) / 100));
            const iAlpha = Math.max(0.12, Math.min(0.99, (parseInt(inputOpPct) || 42) / 100));
            const root = document.documentElement;
            root.style.setProperty("--card-r", cr);
            root.style.setProperty("--card-g", cg);
            root.style.setProperty("--card-b", cb);
            root.style.setProperty("--card-alpha", cAlpha.toFixed(2));
            root.style.setProperty("--input-r", ir);
            root.style.setProperty("--input-g", ig);
            root.style.setProperty("--input-b", ib);
            root.style.setProperty("--input-alpha", iAlpha.toFixed(2));
            root.style.setProperty("--border-glow", `rgba(${br}, ${bg}, ${bb}, 0.45)`);
        }

        function applyGlassTransparentPreset() {
            const cardOp = 26, inputOp = 34, ov = 28;
            document.getElementById("cfgCardOpacity").value = cardOp;
            document.getElementById("cardOpacityValLabel").textContent = cardOp + "%";
            document.getElementById("cfgInputOpacity").value = inputOp;
            document.getElementById("inputOpacityValLabel").textContent = inputOp + "%";
            document.getElementById("cfgBgOverlay").value = ov;
            document.getElementById("bgOverlayValLabel").textContent = ov + "%";
            taskConfig.cardOpacity = cardOp;
            taskConfig.inputOpacity = inputOp;
            taskConfig.bgOverlay = ov;
            applyBoxThemeVariables(taskConfig.cardColor, taskConfig.inputColor, cardOp, inputOp, taskConfig.borderColor);
            applyGlobalAppearance();
            showToast("Đã bật chế độ trong suốt ngắm nền!", "success");
        }

        function toggleBgPreviewInput() {
            const modeEl = document.getElementById("cfgBgMode");
            const wrapEl = document.getElementById("cfgBgUrlWrap");
            const lblEl = document.getElementById("cfgBgUrlLabel");
            if (!modeEl || !wrapEl) return;
            const mode = modeEl.value;
            wrapEl.style.display = mode === "default" ? "none" : "block";
            if (lblEl) {
                lblEl.textContent = mode === "video"
                    ? "Dán Link Video Nền (.mp4 / .webm hoặc link YouTube)"
                    : "Dán Link Ảnh Nền (i.ibb.co, imgur, drive...)";
            }
            previewBgUrlLive();
        }

        function previewBgUrlLive() {
            const mode = document.getElementById("cfgBgMode").value;
            const url = document.getElementById("cfgBgUrl").value.trim();
            if (!url) return;
            taskConfig.bgMode = mode;
            taskConfig.bgUrl = url;
            applyGlobalAppearance();
        }

        function fallbackToRgbBgOnError() {
            const mediaBox = document.getElementById("globalMediaBg");
            const overlay = document.getElementById("globalMediaOverlay");
            const aurora = document.getElementById("defaultAuroraBg");
            const grid = document.getElementById("defaultGridBg");
            mediaBox.style.display = "none";
            mediaBox.innerHTML = "";
            mediaBox.dataset.currentSrc = "";
            overlay.style.display = "none";
            aurora.style.display = "block";
            grid.style.display = "block";
        }

        function applyMaintenanceModeUI() {
            const overlay = document.getElementById("siteMaintenanceOverlay");
            const msgEl = document.getElementById("maintenanceCustomMessage");
            if (!overlay) return;
            if (msgEl) msgEl.textContent = taskConfig.maintenanceMessage || "Hệ thống đang được cập nhật tính năng mới. Vui lòng quay lại sau!";
            const shouldLock = !!taskConfig.maintenanceEnabled && !isAdminLogged;
            overlay.style.display = shouldLock ? "flex" : "none";
        }

        function syncBackgroundMusicPlayer() {
            const host = document.getElementById("bgMusicMediaHost");
            const mUrl = (taskConfig.musicUrl || "").trim();
            const enabled = taskConfig.musicEnabled !== false && !!mUrl;
            if (!host) return;
            if (!enabled) {
                host.innerHTML = "";
                activeMusicUrlLoaded = "";
                return;
            }
            if (activeMusicUrlLoaded === mUrl) return;
            activeMusicUrlLoaded = mUrl;
            const vInfo = parseVideoLinkInfo(mUrl);
            if (vInfo && vInfo.platform === "youtube") {
                host.innerHTML = `<iframe id="bgMusicYtFrame" src="https://www.youtube.com/embed/${vInfo.id}?autoplay=1&loop=1&playlist=${vInfo.id}&controls=0&playsinline=1&enablejsapi=1" allow="autoplay; encrypted-media"></iframe>`;
            } else {
                host.innerHTML = `<audio id="bgMusicAudioEl" src="${mUrl}" autoplay loop preload="auto"></audio>`;
                const aud = document.getElementById("bgMusicAudioEl");
                if (aud) aud.play().catch(() => {});
            }
        }

        function unlockAutoplayMusicOnFirstGesture() {
            const aud = document.getElementById("bgMusicAudioEl");
            if (aud && aud.paused) aud.play().catch(() => {});
            const yt = document.getElementById("bgMusicYtFrame");
            if (yt && yt.contentWindow) {
                try { yt.contentWindow.postMessage(JSON.stringify({ event: "command", func: "playVideo", args: [] }), "*"); } catch (e) {}
            }
        }
        ["pointerdown", "touchstart", "keydown"].forEach(evt => {
            window.addEventListener(evt, unlockAutoplayMusicOnFirstGesture, { once: true, passive: true });
        });

        function mapFontPresetToFamily(preset) {
            if (preset === "tech") return "'JetBrains Mono', monospace";
            if (preset === "rounded") return "'Nunito', 'Be Vietnam Pro', sans-serif";
            if (preset === "cyber") return "'Orbitron', 'Be Vietnam Pro', sans-serif";
            if (preset === "serif") return "'Playfair Display', Georgia, serif";
            if (preset === "script") return "'Pacifico', 'Be Vietnam Pro', cursive";
            if (preset === "decorative") return "'Caveat', 'Be Vietnam Pro', cursive";
            return "'Be Vietnam Pro', sans-serif";
        }

        function buildParticlesIfNeeded() {
            const layer = document.getElementById("ambientParticlesLayer");
            if (!layer || layer.dataset.built === "1") return;
            layer.dataset.built = "1";
            let htmlOut = "";
            for (let i = 0; i < 14; i++) {
                const sz = 3 + (i % 4) * 2;
                const leftPct = ((i * 7.3) % 98).toFixed(1);
                const dur = (11 + (i % 6) * 3).toFixed(1);
                const delay = -((i * 1.9) % 12).toFixed(1);
                htmlOut += `<span class="fx-particle" style="width:${sz}px;height:${sz}px;left:${leftPct}%;animation-duration:${dur}s;animation-delay:${delay}s;"></span>`;
            }
            layer.innerHTML = htmlOut;
        }

        function applyFontBlurAndFx() {
            const hFont = mapFontPresetToFamily(taskConfig.headingFont || "modern");
            const mFont = mapFontPresetToFamily(taskConfig.marqueeFont || taskConfig.headingFont || "modern");
            const bFont = mapFontPresetToFamily(taskConfig.bodyFont || "modern");
            const blurPx = Math.max(0, Math.min(36, parseInt(taskConfig.glassBlur !== undefined ? taskConfig.glassBlur : 14) || 14));
            const radPx = Math.max(8, Math.min(36, parseInt(taskConfig.cardRadius !== undefined ? taskConfig.cardRadius : 24) || 24));
            const borderFxOn = taskConfig.borderFxEnabled !== false;
            const particlesFxOn = taskConfig.particlesFxEnabled !== false;

            document.documentElement.style.setProperty("--font-heading", hFont);
            document.documentElement.style.setProperty("--font-marquee", mFont);
            document.documentElement.style.setProperty("--font-body", bFont);
            document.documentElement.style.setProperty("--glass-blur", blurPx + "px");
            document.documentElement.style.setProperty("--card-radius", radPx + "px");

            document.body.classList.toggle("no-border-fx", !borderFxOn);
            document.body.classList.toggle("no-particles-fx", !particlesFxOn);
            if (particlesFxOn) buildParticlesIfNeeded();
        }

        function previewFontBlurFxLive() {
            taskConfig.headingFont = document.getElementById("cfgHeadingFontPreset").value;
            taskConfig.marqueeFont = document.getElementById("cfgMarqueeFontPreset").value;
            taskConfig.bodyFont = document.getElementById("cfgBodyFontPreset").value;
            taskConfig.glassBlur = parseInt(document.getElementById("cfgGlassBlur").value) || 14;
            taskConfig.cardRadius = parseInt(document.getElementById("cfgCardRadius").value) || 24;
            taskConfig.borderFxEnabled = document.getElementById("cfgBorderFxEnabled").checked;
            taskConfig.particlesFxEnabled = document.getElementById("cfgParticlesFxEnabled").checked;
            applyFontBlurAndFx();
        }

        async function checkDeadLinkStatus(inputId, badgeId) {
            const inp = document.getElementById(inputId);
            const badge = document.getElementById(badgeId);
            if (!inp || !badge) return;
            const rawVal = inp.value.trim();
            if (!rawVal) {
                badge.innerHTML = `<span style="color:#ff9ab3;">⚠️ Chưa nhập đoạn code Lua hoặc đường link!</span>`;
                return;
            }
            const rawMatch = rawVal.match(/https?:\/\/[^\s"')]+/);
            if (!rawMatch) {
                badge.innerHTML = `<span style="color:var(--neon-mint);">✅ Đã nhận đoạn code Lua trực tiếp.</span>`;
                return;
            }
            const targetUrl = rawMatch[0];
            badge.innerHTML = `<span style="color:var(--cyber-cyan);">⏳ Đang kiểm tra link trong code...</span>`;
            try {
                await fetch(targetUrl, { mode: "no-cors", cache: "no-store" });
                badge.innerHTML = `<span style="color:var(--neon-mint);">✅ Link có thể truy cập (${targetUrl.slice(0, 48)}${targetUrl.length > 48 ? "..." : ""})</span>`;
            } catch (e) {
                badge.innerHTML = `<span style="color:#ff9ab3;">❌ Link lỗi hoặc bị chặn truy cập, hãy kiểm tra lại!</span>`;
            }
        }

        function applyGlobalAppearance() {
            applyBrandingAndFavicon();
            applyMaintenanceModeUI();
            applyUpdateNoticeUI();
            syncBackgroundMusicPlayer();
            applyTextColorTheme(taskConfig.textColor, taskConfig.headingColor, taskConfig.tabColor, taskConfig.subTextColor);
            applyFontBlurAndFx();
            applyBoxThemeVariables(taskConfig.cardColor, taskConfig.inputColor, taskConfig.cardOpacity, taskConfig.inputOpacity, taskConfig.borderColor);

            const bar = document.getElementById("marqueeBarWrap");
            const badge = document.getElementById("marqueeTagBadge");
            const txt = document.getElementById("marqueeDisplay");
            if (bar && badge && txt) {
                bar.style.display = (taskConfig.marqueeEnabled === false) ? "none" : "flex";
                badge.innerHTML = `<i class="fas fa-bullhorn"></i> ${taskConfig.marqueeBadge || "Thông Báo"}`;
                txt.textContent = taskConfig.announcement || "";
                const speed = Math.max(8, Math.min(60, parseInt(taskConfig.marqueeSpeed) || 24));
                txt.style.animationDuration = speed + "s";
                const colorMap = { white: "#ffffff", gold: "#ffd166", cyan: "#2cf5ff", mint: "#2ef2b8" };
                txt.style.color = colorMap[taskConfig.marqueeStyle] || "#ffffff";
            }

            const mediaBox = document.getElementById("globalMediaBg");
            const overlay = document.getElementById("globalMediaOverlay");
            const aurora = document.getElementById("defaultAuroraBg");
            const grid = document.getElementById("defaultGridBg");
            const bgMode = taskConfig.bgMode || "default";
            const bgUrl = (taskConfig.bgUrl || "").trim();
            const op = Math.max(10, Math.min(90, parseInt(taskConfig.bgOverlay) || 36)) / 100;

            if (bgMode === "default" || !bgUrl) {
                fallbackToRgbBgOnError();
                return;
            }
            aurora.style.display = "none"; grid.style.display = "none";
            overlay.style.display = "block"; overlay.style.background = `rgba(6, 3, 17, ${op})`;
            mediaBox.style.display = "block";

            if (bgMode === "image") {
                const imgSrc = normalizeImgUrl(bgUrl);
                if (mediaBox.dataset.currentSrc !== "img:" + imgSrc) {
                    mediaBox.dataset.currentSrc = "img:" + imgSrc;
                    mediaBox.innerHTML = `<img src="${imgSrc}" referrerpolicy="no-referrer" onerror="fallbackToRgbBgOnError()" alt="Background">`;
                }
            } else if (bgMode === "video") {
                const vInfo = parseVideoLinkInfo(bgUrl);
                if (mediaBox.dataset.currentSrc !== "vid:" + bgUrl) {
                    mediaBox.dataset.currentSrc = "vid:" + bgUrl;
                    if (vInfo && vInfo.platform === "youtube") {
                        mediaBox.innerHTML = `<iframe src="https://www.youtube.com/embed/${vInfo.id}?autoplay=1&mute=1&loop=1&playlist=${vInfo.id}&controls=0&rel=0&modestbranding=1&playsinline=1" allow="autoplay; encrypted-media; picture-in-picture" referrerpolicy="no-referrer-when-downgrade"></iframe>`;
                    } else {
                        mediaBox.innerHTML = `<video src="${bgUrl}" autoplay muted loop playsinline onerror="fallbackToRgbBgOnError()"></video>`;
                    }
                }
            }
        }

        function updateLiquidNavPills(activeKey) {
            const key = activeKey || "scripts";
            const dNav = document.getElementById("desktopLiquidNav");
            const dPill = document.getElementById("desktopLiquidPill");
            if (dNav && dPill) {
                const targetBtn = dNav.querySelector(`.nav-btn[data-tab="${key}"]`) || dNav.querySelector(".nav-btn.active");
                if (targetBtn && targetBtn.offsetWidth > 0) {
                    dPill.style.width = targetBtn.offsetWidth + "px";
                    dPill.style.transform = `translateX(${targetBtn.offsetLeft - 5}px)`;
                }
            }
            const mGrid = document.getElementById("mobileLiquidGrid");
            const mPill = document.getElementById("mobileLiquidPill");
            if (mGrid && mPill) {
                const targetMobile = mGrid.querySelector(`.bnav-item[data-tab="${key}"]`) || mGrid.querySelector(".bnav-item.active");
                if (targetMobile && targetMobile.offsetWidth > 0) {
                    mPill.style.width = targetMobile.offsetWidth + "px";
                    mPill.style.transform = `translateX(${targetMobile.offsetLeft}px)`;
                }
            }
        }

        function initLiquidTouchSlide(containerEl, pillEl, itemSelector, padOffset) {
            if (!containerEl || !pillEl) return;
            let dragging = false, startX = 0, currentCenterX = 0;
            const getItems = () => Array.from(containerEl.querySelectorAll(itemSelector));
            const snapToClientX = (clientX, commit) => {
                const rect = containerEl.getBoundingClientRect();
                const items = getItems();
                if (!items.length) return;
                let best = items[0], minDist = Infinity;
                items.forEach(btn => {
                    const bRect = btn.getBoundingClientRect();
                    const d = Math.abs(clientX - (bRect.left + bRect.width / 2));
                    if (d < minDist) { minDist = d; best = btn; }
                });
                const w = best.offsetWidth;
                const maxLeft = Math.max(0, containerEl.clientWidth - w - padOffset * 2);
                const clamped = Math.max(0, Math.min(maxLeft, clientX - rect.left - w / 2 - padOffset));
                if (!commit) {
                    pillEl.classList.add("is-dragging");
                    pillEl.style.width = w + "px";
                    pillEl.style.transform = `translateX(${clamped}px) scale(1.06, 0.94)`;
                } else {
                    pillEl.classList.remove("is-dragging");
                    if (best.dataset.tab) switchPublicTab(best.dataset.tab);
                }
            };
            containerEl.addEventListener("touchstart", e => {
                if (!e.touches || !e.touches[0]) return;
                dragging = true; startX = e.touches[0].clientX; currentCenterX = startX;
            }, { passive: true });
            containerEl.addEventListener("touchmove", e => {
                if (!dragging || !e.touches || !e.touches[0]) return;
                currentCenterX = e.touches[0].clientX;
                if (Math.abs(currentCenterX - startX) > 6) snapToClientX(currentCenterX, false);
            }, { passive: true });
            containerEl.addEventListener("touchend", () => {
                if (!dragging) return;
                dragging = false;
                if (Math.abs(currentCenterX - startX) > 6) snapToClientX(currentCenterX, true);
                else pillEl.classList.remove("is-dragging");
            });
        }

        function switchPublicTab(tab) {
            document.body.classList.remove("view-wallpaper-mode");
            const peekText = document.getElementById("wallpaperPeekText");
            const peekIcon = document.getElementById("wallpaperPeekIcon");
            if (peekText) peekText.textContent = "Ngắm Nền";
            if (peekIcon) peekIcon.className = "fas fa-eye";
            if (detailCountdownTimer) { clearInterval(detailCountdownTimer); detailCountdownTimer = null; }

            const views = {
                scripts: "viewScripts", detail: "viewItemDetail", getkey: "viewGetKey",
                apkstore: "viewApkStore", checkkey: "viewCheckKey", admin: "viewAdmin"
            };
            const desktopBtns = { scripts: "tabBtnScripts", getkey: "tabBtnGetKey", apkstore: "tabBtnApkStore", checkkey: "tabBtnCheckKey" };
            const mobileBtns = { scripts: "bnavScripts", getkey: "bnavGetKey", apkstore: "bnavApkStore", checkkey: "bnavCheckKey" };

            Object.values(views).forEach(v => { const el = document.getElementById(v); if (el) el.style.display = "none"; });
            if (views[tab]) document.getElementById(views[tab]).style.display = "block";

            const highlightKey = (tab === "detail") ? previousPublicTab : tab;
            Object.keys(desktopBtns).forEach(k => document.getElementById(desktopBtns[k]).classList.toggle("active", k === highlightKey));
            Object.keys(mobileBtns).forEach(k => { const el = document.getElementById(mobileBtns[k]); if (el) el.classList.toggle("active", k === highlightKey); });
            updateLiquidNavPills(highlightKey);

            if (tab !== "detail") previousPublicTab = tab;
            if (tab === "apkstore") renderPublicApkStore();
            if (tab === "scripts") renderPublicScriptsStore();
            if (tab === "checkkey") renderMySavedKeysHistory();
            window.scrollTo({ top: 0, behavior: "smooth" });
        }

        function goBackFromDetailTab() { switchPublicTab(previousPublicTab || "scripts"); }

        function handleAdminTabClick() {
            if (isAdminLogged) switchPublicTab("admin");
            else { document.getElementById("adminLoginModal").style.display = "flex"; document.getElementById("adminPassInput").focus(); }
        }
        function closeAdminModal() { document.getElementById("adminLoginModal").style.display = "none"; }
        function submitAdminLogin() {
            if (document.getElementById("adminPassInput").value.trim() !== ADMIN_PASSWORD) return showToast("Sai mật khẩu Admin!", "error");
            isAdminLogged = true;
            localStorage.setItem("duyah_admin_auth", "1");
            document.getElementById("adminPassInput").value = "";
            closeAdminModal();
            const fLbl = document.getElementById("footerAdminLabel"); if (fLbl) fLbl.textContent = "Quản Trị (Đã Đăng Nhập)";
            applyMaintenanceModeUI();
            switchPublicTab("admin");
            listenAdminData();
            showToast("Đăng nhập Admin thành công!", "success");
        }
        function adminLogout() {
            isAdminLogged = false; localStorage.removeItem("duyah_admin_auth");
            const fLbl = document.getElementById("footerAdminLabel"); if (fLbl) fLbl.textContent = "Quản Trị";
            applyMaintenanceModeUI();
            switchPublicTab("scripts");
        }

        function showToast(msg, type = "info") {
            const el = document.getElementById("toastBox");
            const txt = document.getElementById("toastText");
            if (el && txt) {
                el.className = "toast" + (type ? " " + type : "");
                txt.textContent = msg;
                el.style.display = "flex";
                el.style.opacity = "1";
                el.style.zIndex = "2147483647";
                clearTimeout(el._t);
                el._t = setTimeout(() => { el.style.display = "none"; }, 4200);
            }
            const statusBox = document.getElementById("appearanceSaveStatusMsg");
            if (statusBox) {
                statusBox.style.display = "block";
                statusBox.style.color = type === "error" ? "#ff9ab3" : "var(--neon-mint)";
                statusBox.textContent = "✅ " + msg;
                clearTimeout(statusBox._t);
                statusBox._t = setTimeout(() => { statusBox.style.display = "none"; }, 5000);
            }
        }

        function copyTextSafe(text, msg) {
            const clean = String(text || "").replace(/\r\n/g, "\n");
            if (navigator.clipboard && window.isSecureContext && navigator.clipboard.writeText) {
                navigator.clipboard.writeText(clean).then(() => showToast(msg, "success")).catch(() => fallbackCopy(clean, msg));
            } else fallbackCopy(clean, msg);
        }
        function fallbackCopy(text, msg) {
            const ta = document.createElement("textarea");
            ta.value = text; ta.style.position = "fixed"; ta.style.left = "-9999px"; ta.style.opacity = "0";
            document.body.appendChild(ta); ta.focus(); ta.select();
            try { document.execCommand("copy"); showToast(msg, "success"); } catch (e) {}
            document.body.removeChild(ta);
        }

        function generateKeyCode() {
            let s = "";
            for (let i = 0; i < SHORT_KEY_RANDOM_LEN; i++) {
                s += SHORT_KEY_CHARS[Math.floor(Math.random() * SHORT_KEY_CHARS.length)];
            }
            return SHORT_KEY_PREFIX + s;
        }
        function getDurationLabel(d) {
            return ({ "2_hours": "2 Giờ", "1_day": "1 Ngày", "3_days": "3 Ngày", "7_days": "7 Ngày", "30_days": "1 Tháng", "lifetime": "Vĩnh Viễn" })[d] || d || "1 Ngày";
        }
        function getDurationDays(d) {
            return ({ "2_hours": 2 / 24, "1_day": 1, "3_days": 3, "7_days": 7, "30_days": 30, "lifetime": Infinity })[d] || 1;
        }
        function formatDateTimeVN(iso) { return iso ? new Date(iso).toLocaleString("vi-VN", { hour12: false }) : "♾️ Vĩnh Viễn"; }
        function getRemainingText(exp) {
            if (!exp) return "♾️ Vĩnh viễn";
            const diff = new Date(exp) - new Date();
            if (diff <= 0) return "⏰ Hết hạn";
            const d = Math.floor(diff / 86400000), h = Math.floor((diff % 86400000) / 3600000), m = Math.floor((diff % 3600000) / 60000);
            return d > 0 ? `${d}d ${h}h` : `${h}h ${m}m`;
        }
        function getUsesText(k) {
            const used = parseInt(k.used_count) || 0;
            if (!k.max_uses || k.max_uses === "unlimited") return `${used}/♾️`;
            return `${used}/${parseInt(k.max_uses) || 1}`;
        }
        function getKeyStatusObj(k) {
            if (k.status === "banned") return { text: "BỊ BAN", cls: "badge-banned" };
            if (k.expires_at && new Date(k.expires_at) < new Date()) return { text: "HẾT HẠN", cls: "badge-expired" };
            if (k.max_uses && k.max_uses !== "unlimited" && (parseInt(k.used_count) || 0) >= (parseInt(k.max_uses) || 1)) {
                return { text: "HẾT LƯỢT", cls: "badge-expired" };
            }
            if (k.status === "used") return { text: "ĐÃ DÙNG", cls: "badge-used" };
            return { text: "CHƯA DÙNG", cls: "badge-unused" };
        }

        function setPublicScriptCategory(cat) {
            currentScriptCatFilter = cat;
            document.querySelectorAll("#publicScriptCatBar .cat-chip").forEach(b => b.classList.toggle("active", b.dataset.cat === cat));
            renderPublicScriptsStore();
        }

        function renderSmartThumbHtml(thumbUrl, altText) {
            const url = normalizeImgUrl(thumbUrl) || DEFAULT_THUMB;
            return `<img class="apk-thumb-bg-blur" src="${url}" referrerpolicy="no-referrer" onerror="this.src='${DEFAULT_THUMB}'" alt=""><img class="apk-thumb-main" src="${url}" referrerpolicy="no-referrer" onerror="this.src='${DEFAULT_THUMB}'" alt="${altText}">`;
        }

        function renderPublicScriptsStore() {
            const grid = document.getElementById("publicScriptsGrid");
            if (!grid) return;
            const kw = ((document.getElementById("publicScriptSearch") || {}).value || "").trim().toLowerCase();
            const sortMode = (document.getElementById("publicScriptSort") || {}).value || "newest";
            const list = allScripts.length > 0 ? allScripts.slice() : DEFAULT_SCRIPTS_SEED.map((x, i) => Object.assign({ id: "seed_" + i }, x));

            document.getElementById("navScriptCount").textContent = list.length;
            document.getElementById("bnavScriptCount").textContent = list.length;
            document.getElementById("heroScriptTotalVal").textContent = list.length + " Bản";
            document.getElementById("statTotalScripts").textContent = allScripts.length;
            document.getElementById("subTabScriptCount").textContent = allScripts.length;

            let filtered = list.filter(sc => {
                const matchCat = currentScriptCatFilter === "ALL" || sc.category === currentScriptCatFilter;
                const matchKw = !kw || (sc.title || "").toLowerCase().includes(kw) || (sc.desc || "").toLowerCase().includes(kw);
                const matchActive = sortMode !== "active_only" || sc.status !== "maint";
                return matchCat && matchKw && matchActive;
            });
            if (sortMode === "popular") filtered.sort((a, b) => (parseInt(b.copies) || 0) - (parseInt(a.copies) || 0));

            if (!filtered.length) {
                grid.innerHTML = `<div style="grid-column:1/-1; text-align:center; padding:30px; color:var(--text-sub);">Không tìm thấy Script phù hợp.</div>`;
                return;
            }

            grid.innerHTML = filtered.map(sc => {
                const videoInfo = parseVideoLinkInfo(sc.video_url);
                const isMaint = sc.status === "maint";
                const stBadge = isMaint ? `<span class="apk-pill pill-maint">🔴 Dừng Hoạt Động</span>`
                    : (sc.status === "new" ? `<span class="apk-pill pill-bypass">✨ Mới Update</span>` : `<span class="apk-pill pill-direct">🟢 Hoạt Động</span>`);
                return `
                    <div class="apk-card ${isMaint ? 'is-maint' : ''}">
                        <div>
                            <div class="apk-thumb-wrap" onclick="openItemDetailTab('script', '${sc.id}')">
                                ${renderSmartThumbHtml(sc.thumbnail, sc.title)}
                                <div class="apk-thumb-overlay"></div>
                                <div class="apk-badges-top">
                                    ${stBadge}
                                    ${videoInfo ? `<span class="apk-pill pill-video"><i class="fas fa-play-circle"></i> Video</span>` : ''}
                                </div>
                                <div class="apk-meta-bottom"><span>${sc.version || 'v1.0'}</span><span>${sc.copies || 0} lượt lấy</span></div>
                            </div>
                            <div class="apk-body">
                                <div>
                                    <div class="apk-cat-tag">${sc.category || 'Blox Fruits'}</div>
                                    <div class="apk-title" onclick="openItemDetailTab('script', '${sc.id}')">${sc.title}</div>
                                    <div class="apk-desc-short">${sc.desc || 'Bấm xem chi tiết để lấy code Lua.'}</div>
                                </div>
                                <div class="apk-actions">
                                    <button class="btn btn-ghost btn-sm" onclick="openItemDetailTab('script', '${sc.id}')"><i class="fas fa-eye" style="color:var(--cyber-cyan);"></i> Chi Tiết</button>
                                    ${isMaint
                                        ? `<button class="btn btn-danger btn-sm" disabled><i class="fas fa-ban"></i> ĐÃ DỪNG HĐ</button>`
                                        : `<button class="btn btn-mint btn-sm" onclick="openItemDetailTab('script', '${sc.id}')"><i class="fas fa-terminal"></i> LẤY SCRIPT</button>`
                                    }
                                </div>
                            </div>
                        </div>
                    </div>`;
            }).join("");
        }

        function sanitizeLuaKeyValue(rawKey) {
            return String(rawKey || "")
                .trim()
                .replace(/\\/g, "\\\\")
                .replace(/"/g, '\\"')
                .replace(/\r?\n/g, "");
        }

        function buildScriptWithKey(baseCode, rawKey) {
            const normalized = String(baseCode || "").replace(/\r\n/g, "\n");
            const k = sanitizeLuaKeyValue(rawKey);
            if (!k) return normalized;

            const lines = normalized.split("\n");
            let foundKeyLine = false;
            const updated = lines.map(line => {
                if (/^\s*getgenv\(\)\s*\.\s*Key\s*=/.test(line)) {
                    foundKeyLine = true;
                    const indent = (line.match(/^\s*/) || [""])[0];
                    return `${indent}getgenv().Key = "${k}"`;
                }
                return line;
            });

            if (!foundKeyLine) {
                updated.splice(lines.length > 0 ? 1 : 0, 0, `getgenv().Key = "${k}"`);
            }
            return updated.join("\n");
        }

        function refreshDetailScriptPreview(encBaseCode) {
            const baseCode = decodeURIComponent(encBaseCode);
            const inp = document.getElementById("detailInjectKeyInput");
            const prevEl = document.getElementById("detailScriptPreviewCode");
            if (prevEl) {
                prevEl.textContent = buildScriptWithKey(baseCode, inp ? inp.value : "");
            }
        }

        function copyScriptWithInjectedKey(id, encBaseCode) {
            const baseCode = decodeURIComponent(encBaseCode);
            const inp = document.getElementById("detailInjectKeyInput");
            const kVal = inp ? inp.value.trim() : "";
            const combined = buildScriptWithKey(baseCode, kVal);
            const sc = allScripts.find(s => s.id === id);
            if (sc) db.ref("scripts/" + id).update({ copies: (parseInt(sc.copies) || 0) + 1 });
            copyTextSafe(combined, kVal ? `Đã copy Script kèm Key ${kVal}!` : "Đã copy Code Script!");
            sendDiscordKeyLog("📋 Copy Script", `Script: **${sc ? sc.title : id}**${kVal ? `\nKey gắn: \`${kVal}\`` : ""}`, 0xa855f7);
        }

        function reportItemIssueToAdmin(itemType, itemTitle) {
            const reason = prompt(`Báo lỗi / cập nhật cho "${itemTitle}":`, "Link lỗi hoặc cần cập nhật bản mới");
            if (!reason || !reason.trim()) return;
            showToast("Đã gửi báo lỗi tới Admin!", "success");
            sendDiscordKeyLog("🚩 Báo Lỗi Sản Phẩm", `Mục: **${itemTitle}** (${itemType})\nNội dung: ${reason.trim()}`, 0xff3b6b);
        }

        function renderDetailVideo(videoInfo) {
            const videoArea = document.getElementById("detailVideoArea");
            if (!videoInfo) { videoArea.innerHTML = ""; return; }
            if (videoInfo.platform === "youtube") {
                videoArea.innerHTML = `<div class="video-embed-box"><iframe src="https://www.youtube.com/embed/${videoInfo.id}?rel=0&modestbranding=1&playsinline=1" title="Video hướng dẫn" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" allowfullscreen></iframe></div>`;
            } else if (/\.(mp4|webm|ogg)(\?.*)?$/i.test(videoInfo.url)) {
                videoArea.innerHTML = `<div class="video-embed-box"><video src="${videoInfo.url}" controls playsinline preload="metadata"></video></div>`;
            } else {
                videoArea.innerHTML = `<div class="tiktok-card-banner"><div style="font-weight:800; font-size:0.84rem;"><i class="fas fa-video" style="color:var(--cyber-cyan);"></i> Video Review / Hướng Dẫn Cài Đặt</div><a href="${videoInfo.url}" target="_blank" class="btn btn-cyan btn-sm"><i class="fas fa-play"></i> Xem Video</a></div>`;
            }
        }

        function openItemDetailTab(type, id) {
            if (detailCountdownTimer) { clearInterval(detailCountdownTimer); detailCountdownTimer = null; }
            if (type === "script") {
                const list = allScripts.length > 0 ? allScripts : DEFAULT_SCRIPTS_SEED.map((x, i) => Object.assign({ id: "seed_" + i }, x));
                const sc = list.find(s => s.id === id);
                if (!sc) return;
                const isMaint = sc.status === "maint";
                const rawVal = String(sc.raw_url || DEFAULT_LUA_TEMPLATE).replace(/\r\n/g, "\n").trim();
                const finalCode = rawVal;

                let savedPresetKey = "";
                try { const arr = JSON.parse(localStorage.getItem("duyah_my_keys") || "[]"); if (arr[0] && arr[0].license_key) savedPresetKey = arr[0].license_key; } catch (e) {}

                document.getElementById("detailBackBtn").innerHTML = `<i class="fas fa-arrow-left"></i> Quay Lại Kho Script`;
                document.getElementById("detailTopBadges").innerHTML = `<span class="apk-pill ${isMaint ? 'pill-maint' : 'pill-direct'}">${isMaint ? '🔴 Đã Dừng Hoạt Động' : '⚡ Code Lua Trực Tiếp'}</span><span class="badge badge-unused">${sc.category || 'Script'}</span>`;
                document.getElementById("detailBannerBox").innerHTML = renderSmartThumbHtml(sc.thumbnail, sc.title);
                document.getElementById("detailCategoryTag").textContent = "SCRIPT HUB • " + (sc.category || "BLOX FRUITS");
                document.getElementById("detailTitle").textContent = sc.title;
                document.getElementById("detailMetaLine").textContent = `Phiên bản: ${sc.version || 'v1.0'} • Lượt sử dụng: ${sc.copies || 0} • Hỗ trợ: Android / iOS / PC`;
                document.getElementById("detailDescText").textContent = sc.desc || "Bấm nút bên dưới để nhận Script.";
                renderDetailVideo(parseVideoLinkInfo(sc.video_url));

                const actionZone = document.getElementById("detailActionZone");
                if (isMaint) {
                    actionZone.innerHTML = `<div class="maint-lock-banner"><div style="font-size:1.05rem; font-weight:900; margin-bottom:4px;"><i class="fas fa-lock"></i> SCRIPT ĐANG TẠM DỪNG HOẠT ĐỘNG</div>Admin đã khóa tính năng lấy mã/link của Script này.</div><button class="btn btn-ghost btn-sm" style="width:100%; margin-top:10px;" onclick="reportItemIssueToAdmin('script', '${sc.title.replace(/'/g, "\\'")}')"><i class="fas fa-flag"></i> Báo Lỗi Cho Admin</button>`;
                } else {
                    const encCode = encodeURIComponent(finalCode);
                    const initialPreview = buildScriptWithKey(finalCode, savedPresetKey);
                    actionZone.innerHTML = `
                        <div style="margin-bottom:8px;">
                            <label class="cfg-label">🔑 Nhập Key (Có Key Sẽ Tự Gắn Vào <code>getgenv().Key = "..."</code>)</label>
                            <input type="text" class="input-field mono" id="detailInjectKeyInput" value="${savedPresetKey}" placeholder="DUYAH-VNX-XXXXX... (hoặc để trống)" oninput="refreshDetailScriptPreview('${encCode}')">
                        </div>
                        <div class="script-quick-box">
                            <span class="script-code-text" id="detailScriptPreviewCode">${initialPreview.replace(/</g, "&lt;")}</span>
                        </div>
                        <div style="display:grid; grid-template-columns:1fr 1fr; gap:8px; margin-bottom:8px;">
                            <button class="btn btn-mint" onclick="copyScriptWithInjectedKey('${sc.id}', '${encCode}')"><i class="fas fa-copy"></i> COPY CODE</button>
                            <button class="btn btn-gold" onclick="switchPublicTab('getkey')"><i class="fas fa-key"></i> LẤY KEY FREE</button>
                        </div>
                        <button class="btn btn-ghost btn-sm" style="width:100%;" onclick="reportItemIssueToAdmin('script', '${sc.title.replace(/'/g, "\\'")}')"><i class="fas fa-flag"></i> Báo Lỗi Script</button>
                    `;
                }
            } else if (type === "apk") {
                const apk = allApks.find(a => a.id === id);
                if (!apk) return;
                const isMaint = apk.status === "maint", isBypass = !!apk.require_bypass;
                document.getElementById("detailBackBtn").innerHTML = `<i class="fas fa-arrow-left"></i> Quay Lại Kho APK`;
                document.getElementById("detailTopBadges").innerHTML = `<span class="apk-pill ${isMaint ? 'pill-maint' : (isBypass ? 'pill-bypass' : 'pill-direct')}">${isMaint ? '🔴 Tạm Dừng Tải' : (isBypass ? '🔗 Vượt Link4M' : '⚡ Tải Trực Tiếp')}</span><span class="badge badge-unused">${apk.category || 'APK'}</span>`;
                document.getElementById("detailBannerBox").innerHTML = renderSmartThumbHtml(apk.thumbnail, apk.title);
                document.getElementById("detailCategoryTag").textContent = "KHO FILE APK • " + (apk.category || "ANDROID");
                document.getElementById("detailTitle").textContent = apk.title;
                document.getElementById("detailMetaLine").textContent = `Phiên bản: ${apk.version || 'v1.0'} • Dung lượng: ${apk.size || 'N/A'} • Lượt tải: ${apk.downloads || 0}`;
                document.getElementById("detailDescText").textContent = apk.desc || "Bản cài đặt chính thức từ DuyAh VNX.";
                renderDetailVideo(parseVideoLinkInfo(apk.video_url));
                const actionZone = document.getElementById("detailActionZone");
                if (isMaint) {
                    actionZone.innerHTML = `<div class="maint-lock-banner"><b><i class="fas fa-lock"></i> FILE APK ĐANG TẠM DỪNG TẢI</b></div>`;
                } else if (!isBypass) {
                    actionZone.innerHTML = `<div style="display:grid; grid-template-columns:1fr auto; gap:8px; margin-bottom:8px;"><button class="btn btn-mint" onclick="executeApkDownload('${apk.id}', '${encodeURIComponent(apk.direct_url)}')"><i class="fas fa-download"></i> TẢI FILE APK NGAY</button><button class="btn btn-ghost" onclick="copyTextSafe('${apk.direct_url}', 'Đã copy link tải!')">Copy Link</button></div>`;
                } else if (apk.bypass_mode === "countdown") {
                    const waitSec = parseInt(apk.bypass_seconds) || 20;
                    actionZone.innerHTML = `<div style="text-align:center;"><div class="timer-ring" id="detailCountdownRing" style="width:64px; height:64px; font-size:1.25rem;">${waitSec}</div><div id="detailUnlockedBox"></div></div>`;
                    let left = waitSec;
                    detailCountdownTimer = setInterval(() => {
                        left--;
                        const r = document.getElementById("detailCountdownRing");
                        if (r) r.textContent = Math.max(0, left);
                        if (left <= 0) {
                            clearInterval(detailCountdownTimer); detailCountdownTimer = null;
                            document.getElementById("detailUnlockedBox").innerHTML = `<button class="btn btn-mint" style="width:100%;" onclick="executeApkDownload('${apk.id}', '${encodeURIComponent(apk.direct_url)}')">TẢI APK NGAY</button>`;
                        }
                    }, 1000);
                } else {
                    const shortUrl = (apk.shortlink_url || "").trim() || apk.direct_url;
                    actionZone.innerHTML = `<button class="btn btn-gold" style="width:100%; padding:14px;" onclick="executeApkDownload('${apk.id}', '${encodeURIComponent(shortUrl)}')"><i class="fas fa-external-link-alt"></i> VƯỢT LINK & TẢI APK</button>`;
                }
            }
            switchPublicTab("detail");
        }

        function setPublicApkCategory(cat) {
            currentApkCatFilter = cat;
            document.querySelectorAll("#publicApkCatBar .cat-chip").forEach(b => b.classList.toggle("active", b.dataset.cat === cat));
            renderPublicApkStore();
        }

        function renderPublicApkStore() {
            const grid = document.getElementById("publicApkGrid");
            if (!grid) return;
            const kw = ((document.getElementById("publicApkSearch") || {}).value || "").trim().toLowerCase();
            const filtered = allApks.filter(a => (currentApkCatFilter === "ALL" || a.category === currentApkCatFilter) && (!kw || (a.title || "").toLowerCase().includes(kw)));
            document.getElementById("showingApkCount").textContent = filtered.length;
            if (!filtered.length) { grid.innerHTML = `<div style="grid-column:1/-1; text-align:center; padding:32px; color:var(--text-sub);">Chưa có tệp APK nào.</div>`; return; }
            grid.innerHTML = filtered.map(apk => {
                const isBypass = !!apk.require_bypass, isMaint = apk.status === "maint";
                const videoInfo = parseVideoLinkInfo(apk.video_url);
                return `<div class="apk-card ${isMaint ? 'is-maint' : ''}"><div class="apk-thumb-wrap" onclick="openItemDetailTab('apk', '${apk.id}')">${renderSmartThumbHtml(apk.thumbnail, apk.title)}<div class="apk-thumb-overlay"></div><div class="apk-badges-top"><span class="apk-pill ${isMaint ? 'pill-maint' : (isBypass ? 'pill-bypass' : 'pill-direct')}">${isMaint ? '🔴 Tạm Dừng' : (isBypass ? 'Vượt Link' : 'Tải Thẳng')}</span>${videoInfo ? `<span class="apk-pill pill-video"><i class="fas fa-play-circle"></i> Video</span>` : ''}</div><div class="apk-meta-bottom"><span>${apk.version || 'v1.0'}</span><span>${apk.size || 'N/A'} • ${apk.downloads || 0} tải</span></div></div><div class="apk-body"><div><div class="apk-cat-tag">${apk.category || 'APK'}</div><div class="apk-title" onclick="openItemDetailTab('apk', '${apk.id}')">${apk.title}</div><div class="apk-desc-short">${apk.desc || 'Bấm xem chi tiết và tải về.'}</div></div><div class="apk-actions"><button class="btn btn-ghost btn-sm" onclick="openItemDetailTab('apk', '${apk.id}')"><i class="fas fa-eye" style="color:var(--cyber-cyan);"></i> Chi Tiết</button>${isMaint ? `<button class="btn btn-danger btn-sm" disabled>TẠM DỪNG</button>` : `<button class="btn ${isBypass ? 'btn-gold' : 'btn-mint'} btn-sm" onclick="openItemDetailTab('apk', '${apk.id}')">${isBypass ? 'VƯỢT LINK & TẢI' : 'TẢI APK NGAY'}</button>`}</div></div></div>`;
            }).join("");
        }

        function executeApkDownload(id, encUrl) {
            const apk = allApks.find(a => a.id === id);
            if (apk) db.ref("apks/" + id).update({ downloads: (parseInt(apk.downloads) || 0) + 1 });
            window.open(decodeURIComponent(encUrl), "_blank");
        }

        function getTaskIconHtml(iconKey) {
            const map = { link4m: '<i class="fas fa-link" style="color:var(--sunset-gold);"></i>', globe: '<i class="fas fa-globe" style="color:var(--cyber-cyan);"></i>', tiktok: '<i class="fab fa-tiktok" style="color:#ff4d79;"></i>', heart: '<i class="fas fa-heart" style="color:#ff3b6b;"></i>', comment: '<i class="fas fa-comment-dots" style="color:var(--cyber-cyan);"></i>', youtube: '<i class="fab fa-youtube" style="color:#ff2a2a;"></i>', users: '<i class="fas fa-users" style="color:var(--neon-mint);"></i>', discord: '<i class="fab fa-discord" style="color:#7289da;"></i>' };
            return map[iconKey] || '<i class="fas fa-link" style="color:var(--sunset-gold);"></i>';
        }
        function getTaskTypeLabel(iconKey) {
            const map = { link4m: "🔗 Vượt Link", globe: "🌐 Truy Cập Web", tiktok: "🎵 TikTok", heart: "❤️ Thả Tim", comment: "💬 Comment", youtube: "▶️ YouTube", users: "👥 Nhóm", discord: "💬 Discord" };
            return map[iconKey] || "🔗 Liên Kết";
        }

        const GETKEY_STATE_STORAGE = "duyah_getkey_progress_v1";
        let timerEndTimestamp = 0;
        let activeCheckTimeouts = {};
        let pendingBypassTaskIdx = null;
        let pendingBypassLeftAt = 0;

        function toggleQuickGuideBox() {
            const grid = document.getElementById("quickGuideStepsGrid");
            const lbl = document.getElementById("quickGuideToggleLabel");
            if (!grid || !lbl) return;
            const hidden = grid.style.display === "none";
            grid.style.display = hidden ? "grid" : "none";
            lbl.textContent = hidden ? "Thu Gọn" : "Mở Hướng Dẫn";
            localStorage.setItem("duyah_guide_collapsed", hidden ? "0" : "1");
        }

        function fillLink4mTaskPreset() {
            const tInp = document.getElementById("newTaskTitleInput");
            const uInp = document.getElementById("newTaskUrlInput");
            const iSel = document.getElementById("newTaskIconInput");
            const originBase = window.location.origin + window.location.pathname;
            if (tInp) tInp.value = "Vượt Link4M lấy Key";
            if (uInp) uInp.value = `https://link4m.com/st?api=YOUR_API&url=${encodeURIComponent(originBase + "?l4m_done=1")}`;
            if (iSel) iSel.value = "link4m";
            showToast("Đã điền mẫu Link4M! Thay YOUR_API bằng API/link của bạn rồi bấm Thêm.", "info");
        }

        function isBypassOrLink4mTask(item) {
            if (!item) return false;
            const combined = `${item.icon || ""} ${item.url || ""} ${item.title || ""}`;
            return item.icon === "link4m" || /link4m|yeumoney|laymangay|traffic|bypass|shortlink/i.test(combined);
        }

        function getTaskSignature() {
            const tasks = taskConfig.tasks || DEFAULT_TASKS;
            return tasks.map(t => `${t.title || ""}|${t.url || ""}|${t.icon || ""}`).join(";");
        }

        function saveGetKeyProgressState() {
            try {
                const normalizedProgress = {};
                Object.keys(taskProgress).forEach(k => {
                    normalizedProgress[k] = taskProgress[k] === "done" ? "done" : "pending";
                });
                const state = {
                    sig: getTaskSignature(),
                    progress: normalizedProgress,
                    timerStarted: !!timerStarted,
                    timerEndTimestamp: timerEndTimestamp || 0,
                    pendingBypassTaskIdx: pendingBypassTaskIdx,
                    pendingBypassLeftAt: pendingBypassLeftAt || 0,
                    updatedAt: Date.now()
                };
                localStorage.setItem(GETKEY_STATE_STORAGE, JSON.stringify(state));
            } catch (e) {}
            updateResetProgressBtnVisibility();
        }

        function updateResetProgressBtnVisibility() {
            const btn = document.getElementById("resetGetKeyProgressBtn");
            if (!btn) return;
            const hasAny = Object.values(taskProgress).some(v => v === "done" || v === "checking") || timerStarted || pendingBypassTaskIdx !== null;
            btn.style.display = hasAny ? "inline-flex" : "none";
        }

        function loadGetKeyProgressState() {
            try {
                const raw = localStorage.getItem(GETKEY_STATE_STORAGE);
                if (!raw) return;
                const st = JSON.parse(raw);
                if (!st || typeof st !== "object") return;
                if (st.updatedAt && (Date.now() - st.updatedAt) > 6 * 3600 * 1000) {
                    localStorage.removeItem(GETKEY_STATE_STORAGE);
                    return;
                }
                if (st.sig && st.sig !== getTaskSignature()) {
                    localStorage.removeItem(GETKEY_STATE_STORAGE);
                    return;
                }
                taskProgress = Object.assign({}, st.progress || {});
                timerStarted = !!st.timerStarted;
                timerEndTimestamp = parseInt(st.timerEndTimestamp) || 0;
                pendingBypassTaskIdx = (typeof st.pendingBypassTaskIdx === "number") ? st.pendingBypassTaskIdx : null;
                pendingBypassLeftAt = parseInt(st.pendingBypassLeftAt) || 0;

                Object.keys(taskProgress).forEach(k => {
                    if (taskProgress[k] === "checking") {
                        taskProgress[k] = "pending";
                    }
                });
            } catch (e) {}
        }

        function checkUrlBypassCallbackOnLoad() {
            try {
                const params = new URLSearchParams(window.location.search || "");
                const isDoneParam = params.get("l4m_done") === "1" || params.get("bypass_ok") === "1";
                if (!isDoneParam) return;

                const tasks = taskConfig.tasks || DEFAULT_TASKS;
                let completedAny = false;
                tasks.forEach((t, idx) => {
                    if (isBypassOrLink4mTask(t) && taskProgress[idx] !== "done") {
                        taskProgress[idx] = "done";
                        completedAny = true;
                    }
                });
                if (completedAny) {
                    pendingBypassTaskIdx = null;
                    pendingBypassLeftAt = 0;
                    saveGetKeyProgressState();
                    showToast("Đã xác nhận vượt link thành công!", "success");
                }
            } catch (e) {}
        }

        document.addEventListener("visibilitychange", () => {
            if (pendingBypassTaskIdx === null) return;
            const idx = pendingBypassTaskIdx;
            const item = (taskConfig.tasks || DEFAULT_TASKS)[idx];
            if (!item) {
                pendingBypassTaskIdx = null;
                pendingBypassLeftAt = 0;
                saveGetKeyProgressState();
                return;
            }
            if (document.hidden) {
                if (!pendingBypassLeftAt) {
                    pendingBypassLeftAt = Date.now();
                    saveGetKeyProgressState();
                }
            } else {
                const awayMs = pendingBypassLeftAt ? (Date.now() - pendingBypassLeftAt) : 0;
                const requiredAwayMs = 10000;
                if (awayMs >= requiredAwayMs) {
                    pendingBypassTaskIdx = null;
                    pendingBypassLeftAt = 0;
                    taskProgress[idx] = "done";
                    saveGetKeyProgressState();
                    renderPublicTaskWall();
                    showToast(`Đã xác minh nhiệm vụ #${idx + 1} (${Math.floor(awayMs / 1000)}s)!`, "success");
                } else {
                    const remSec = Math.max(1, Math.ceil((requiredAwayMs - awayMs) / 1000));
                    taskProgress[idx] = "pending";
                    pendingBypassLeftAt = 0;
                    saveGetKeyProgressState();
                    renderPublicTaskWall();
                    showToast(`Bạn quay lại quá nhanh! Hãy vượt link đủ ít nhất 10s (còn ~${remSec}s).`, "error");
                }
            }
        });

        function resetSavedGetKeyProgress(notify) {
            Object.values(activeCheckTimeouts).forEach(tid => clearTimeout(tid));
            activeCheckTimeouts = {};
            if (timerInterval) { clearInterval(timerInterval); timerInterval = null; }
            taskProgress = {};
            timerStarted = false;
            timerEndTimestamp = 0;
            pendingBypassTaskIdx = null;
            pendingBypassLeftAt = 0;
            localStorage.removeItem(GETKEY_STATE_STORAGE);
            const c1 = document.getElementById("chipStep1");
            const c2 = document.getElementById("chipStep2");
            const c3 = document.getElementById("chipStep3");
            if (c1) c1.className = "step-chip active";
            if (c2) c2.className = "step-chip";
            if (c3) c3.className = "step-chip";
            const tPanel = document.getElementById("timerPanel");
            const rPanel = document.getElementById("rewardPanel");
            if (tPanel) tPanel.style.display = "none";
            if (rPanel) rPanel.style.display = "none";
            const btn = document.getElementById("claimKeyBtn");
            if (btn) {
                btn.style.display = "inline-flex";
                btn.disabled = true;
                btn.innerHTML = '<i class="fas fa-lock"></i> HOÀN THÀNH NHIỆM VỤ ĐỂ MỞ KHÓA KEY';
            }
            renderPublicTaskWall();
            updateResetProgressBtnVisibility();
            if (notify) showToast("Đã đặt lại tiến độ làm nhiệm vụ!", "info");
        }

        function renderPublicTaskWall() {
            const listEl = document.getElementById("publicTaskList");
            if (!listEl) return;
            const tasks = taskConfig.tasks || DEFAULT_TASKS;
            let doneCount = 0;

            listEl.innerHTML = tasks.map((t, idx) => {
                const st = taskProgress[idx] || "pending";
                if (st === "done") doneCount++;
                const isBypass = isBypassOrLink4mTask(t);
                const subNote = isBypass ? " • Vượt link (tối thiểu 10s)" : " • Nhiệm vụ nhanh";
                let actHtml = "";
                if (st === "done") {
                    actHtml = `<span class="badge badge-used">✅ Đã Xong</span>`;
                } else if (st === "checking") {
                    actHtml = `<span style="color:var(--cyber-cyan); font-size:0.78rem; font-weight:700;"><i class="fas fa-spinner fa-spin"></i> Đang xác minh...</span>`;
                } else {
                    actHtml = `<button class="btn ${isBypass ? 'btn-gold' : 'btn-grad'} btn-sm" onclick="startSingleTask(${idx})">${isBypass ? 'Vượt Link' : 'Làm ngay'}</button>`;
                }
                return `<div class="task-card ${st}"><div class="task-left"><div class="task-icon">${getTaskIconHtml(t.icon)}</div><div><div class="task-title">${t.title}</div><div class="task-sub">Bước #${idx + 1} • ${getTaskTypeLabel(t.icon)}${subNote}</div></div></div>${actHtml}</div>`;
            }).join("");

            const counterEl = document.getElementById("taskCounterText");
            if (counterEl) counterEl.textContent = `${doneCount}/${tasks.length}`;
            updateResetProgressBtnVisibility();

            if (doneCount === tasks.length && tasks.length > 0) {
                if (!timerStarted || !timerInterval) {
                    beginCountdownVerification();
                }
            }
        }

        function startSingleTask(idx) {
            const item = (taskConfig.tasks || DEFAULT_TASKS)[idx];
            if (!item || taskProgress[idx] === "done" || taskProgress[idx] === "checking") return;

            const isBypass = isBypassOrLink4mTask(item);
            if (isBypass) {
                pendingBypassTaskIdx = idx;
                pendingBypassLeftAt = 0;
                taskProgress[idx] = "checking";
                saveGetKeyProgressState();
                renderPublicTaskWall();
                window.open(item.url, "_blank");
                showToast("Hãy vượt link ít nhất 10 giây rồi quay lại trang này!", "info");
                return;
            }

            window.open(item.url, "_blank");
            taskProgress[idx] = "checking";
            renderPublicTaskWall();
            if (activeCheckTimeouts[idx]) clearTimeout(activeCheckTimeouts[idx]);
            activeCheckTimeouts[idx] = setTimeout(() => {
                delete activeCheckTimeouts[idx];
                taskProgress[idx] = "done";
                saveGetKeyProgressState();
                renderPublicTaskWall();
                showToast(`Hoàn thành nhiệm vụ #${idx + 1} (đã lưu tiến độ)!`, "success");
            }, 5000);
        }

        function beginCountdownVerification() {
            timerStarted = true;
            const totalWait = Math.max(1, parseInt(taskConfig.waitSeconds) || 60);
            if (!timerEndTimestamp || isNaN(timerEndTimestamp)) {
                timerEndTimestamp = Date.now() + totalWait * 1000;
            }
            saveGetKeyProgressState();

            const c1 = document.getElementById("chipStep1");
            const c2 = document.getElementById("chipStep2");
            const tPanel = document.getElementById("timerPanel");
            const disp = document.getElementById("countdownDisplay");
            const btn = document.getElementById("claimKeyBtn");

            if (c1) c1.className = "step-chip done";
            if (c2) c2.className = "step-chip active";
            if (tPanel) tPanel.style.display = "block";

            if (timerInterval) {
                clearInterval(timerInterval);
                timerInterval = null;
            }

            const tick = () => {
                const left = Math.ceil((timerEndTimestamp - Date.now()) / 1000);
                if (left <= 0) {
                    if (timerInterval) {
                        clearInterval(timerInterval);
                        timerInterval = null;
                    }
                    if (disp) disp.innerHTML = '<i class="fas fa-check"></i>';
                    if (btn) {
                        btn.disabled = false;
                        btn.innerHTML = '<i class="fas fa-key"></i> NHẬN KEY NGAY BÂY GIỜ';
                    }
                } else {
                    if (disp) disp.textContent = left;
                    if (btn) {
                        btn.disabled = true;
                        btn.innerHTML = `<i class="fas fa-clock"></i> ĐỢI XÁC MINH (${left}s)`;
                    }
                }
            };

            tick();
            timerInterval = setInterval(tick, 1000);
        }

        function saveKeyToLocalHistory(keyObj) {
            try { const list = JSON.parse(localStorage.getItem("duyah_my_keys") || "[]"); list.unshift(keyObj); localStorage.setItem("duyah_my_keys", JSON.stringify(list.slice(0, 10))); } catch (e) {}
        }

        function renderMySavedKeysHistory() {
            const box = document.getElementById("mySavedKeysHistory");
            if (!box) return;
            let list = [];
            try { list = JSON.parse(localStorage.getItem("duyah_my_keys") || "[]"); } catch (e) {}
            if (!list.length) { box.innerHTML = `<div style="font-size:0.78rem; color:var(--text-sub);">Chưa có key nào được lưu trên trình duyệt này.</div>`; return; }
            box.innerHTML = list.map((k, idx) => `<div class="device-row"><div style="min-width:0; flex:1;"><span class="mono-key">${k.license_key}</span><div style="font-size:0.72rem; color:var(--text-sub);">Gói: ${getDurationLabel(k.duration)} • Tạo lúc: ${formatDateTimeVN(k.created_at)}</div></div><div style="display:flex; gap:6px;"><button class="btn btn-mint btn-sm" onclick="copyHistoryKeyByIndex(${idx})">Copy</button><button class="btn btn-ghost btn-sm" onclick="checkHistoryKeyByIndex(${idx})">Kiểm Tra</button></div></div>`).join("");
        }

        function copyHistoryKeyByIndex(idx) {
            try { const list = JSON.parse(localStorage.getItem("duyah_my_keys") || "[]"); if (list[idx]) copyTextSafe(list[idx].license_key, "Đã copy key!"); } catch (e) {}
        }
        function checkHistoryKeyByIndex(idx) {
            try { const list = JSON.parse(localStorage.getItem("duyah_my_keys") || "[]"); if (list[idx]) { document.getElementById("checkKeyInput").value = list[idx].license_key; runPublicCheckKey(); } } catch (e) {}
        }

        async function claimTaskKey() {
            const cdMins = parseInt(taskConfig.cooldownMinutes) || 0;
            if (cdMins > 0) {
                const lastClaim = parseInt(localStorage.getItem("duyah_last_claim_ts") || "0");
                if (lastClaim > 0 && (Date.now() - lastClaim) < cdMins * 60000) {
                    return showToast(`Vui lòng đợi thêm ${Math.ceil((cdMins * 60000 - (Date.now() - lastClaim)) / 60000)} phút để lấy key tiếp!`, "error");
                }
            }
            const btn = document.getElementById("claimKeyBtn"); btn.disabled = true;
            const info = await getClientTelemetry();
            const newKey = generateKeyCode(), now = new Date();
            const dur = taskConfig.freeDuration || "1_day", devs = taskConfig.freeDevices || "1", days = getDurationDays(dur);
            const expires_at = (dur !== "lifetime" && days !== Infinity) ? new Date(now.getTime() + days * 86400000).toISOString() : null;
            const payload = {
                license_key: newKey,
                status: "unused",
                duration: dur,
                devices: devs,
                max_uses: "1",
                used_count: 0,
                note: `GetKey • ${info.device} • ${info.location}`,
                client_device: info.device,
                client_location: info.location,
                client_ip: info.ip,
                created_at: now.toISOString(),
                expires_at,
                created_by: "TaskWeb"
            };
            db.ref("keys").push(payload).then(() => {
                localStorage.setItem("duyah_last_claim_ts", String(Date.now()));
                latestRewardKeyObj = payload; saveKeyToLocalHistory(payload);
                taskProgress = {}; timerStarted = false; timerEndTimestamp = 0; localStorage.removeItem(GETKEY_STATE_STORAGE); updateResetProgressBtnVisibility();
                document.getElementById("timerPanel").style.display = "none"; btn.style.display = "none";
                document.getElementById("rewardPanel").style.display = "block";
                document.getElementById("chipStep3").className = "step-chip active";
                document.getElementById("generatedKeyText").textContent = newKey;
                document.getElementById("generatedKeyMeta").textContent = `Hạn dùng: ${getDurationLabel(dur)} • Thiết bị: ${devs === "unlimited" ? "Không giới hạn" : devs + " Máy"}`;
                showToast("Cấp key thành công!", "success");
                sendDiscordKeyLog(
                    "🔑 Lấy Key Free Thành Công",
                    `Key: \`${newKey}\`\nGói: **${getDurationLabel(dur)}** | Máy: **${devs}**`,
                    0x00f5a0,
                    [{ name: "⚡ Hành Động", value: "Lấy Key Free", inline: true }]
                );
            });
        }

        function copyGeneratedKey() { if (latestRewardKeyObj) copyTextSafe(latestRewardKeyObj.license_key, "Đã copy mã key!"); }
        function copyLatestBill() { if (latestRewardKeyObj) { openBillModal(latestRewardKeyObj); copyFormattedBillFromModal(); } }

        function openBillModal(k) {
            if (!k) return;
            activeBillKeyObj = k;
            document.getElementById("billModalKey").textContent = k.license_key;
            document.getElementById("billModalCreated").textContent = formatDateTimeVN(k.created_at);
            document.getElementById("billModalExpires").textContent = formatDateTimeVN(k.expires_at);
            document.getElementById("billModalDuration").textContent = getDurationLabel(k.duration);
            document.getElementById("billModalRemaining").textContent = getRemainingText(k.expires_at);
            document.getElementById("billModalUses").textContent = getUsesText(k);
            document.getElementById("billModalDevices").textContent = k.devices === "unlimited" ? "Không giới hạn" : (k.devices || "1") + " Máy";
            document.getElementById("billModalStatus").textContent = getKeyStatusObj(k).text;
            document.getElementById("billModalNote").textContent = (k.note || "DuyAh VNX") + ((k.status === "banned" && k.ban_reason) ? " • Lý do ban: " + k.ban_reason : "");
            document.getElementById("billPreviewModal").style.display = "flex";
        }
        function closeBillModal() { document.getElementById("billPreviewModal").style.display = "none"; }
        function copyFormattedBillFromModal() {
            if (!activeBillKeyObj) return;
            copyTextSafe(`🔑 KEY: ${activeBillKeyObj.license_key}\n📅 Tạo: ${formatDateTimeVN(activeBillKeyObj.created_at)}\n⏳ Hết hạn: ${formatDateTimeVN(activeBillKeyObj.expires_at)}\n⏱️ Gói: ${getDurationLabel(activeBillKeyObj.duration)}\n🔢 Lượt dùng: ${getUsesText(activeBillKeyObj)}`, "Đã copy Bill Key!");
        }
        function copyOnlyKeyFromModal() { if (activeBillKeyObj) copyTextSafe(activeBillKeyObj.license_key, "Đã copy mã key!"); }

        function runPublicCheckKey() {
            const raw = document.getElementById("checkKeyInput").value.trim().toUpperCase();
            const box = document.getElementById("checkKeyResultBox"); box.style.display = "block";
            if (!raw) return box.innerHTML = `<div style="color:#ffd6e0; font-weight:700;">Vui lòng nhập mã key!</div>`;
            db.ref("keys").orderByChild("license_key").equalTo(raw).once("value").then(snap => {
                let found = null; snap.forEach(c => found = c.val());
                if (!found) {
                    sendDiscordKeyLog(
                        "🔍 Kiểm Tra Key (Không Tồn Tại)",
                        `Mã kiểm tra: \`${raw}\` • Kết quả: **Không tồn tại**`,
                        0xff3b6b,
                        [{ name: "⚡ Hành Động", value: "Kiểm Tra Key", inline: true }]
                    );
                    return box.innerHTML = `<div style="color:#ffd6e0; font-weight:700;">Key không tồn tại!</div>`;
                }
                activeBillKeyObj = found;
                const st = getKeyStatusObj(found);
                box.innerHTML = `<div class="device-row"><div style="min-width:0; flex:1;"><span class="mono-key">${found.license_key}</span> • <span class="badge ${st.cls}">${st.text}</span><div style="font-size:0.78rem; color:var(--text-sub); margin-top:4px;">Còn lại: <b>${getRemainingText(found.expires_at)}</b> • Lượt: <b>${getUsesText(found)}</b></div></div><button class="btn btn-gold btn-sm" onclick="openBillModal(activeBillKeyObj)">Xem Bill</button></div>`;
                sendDiscordKeyLog(
                    "🔍 Kiểm Tra Key",
                    `Key: \`${found.license_key}\` • Trạng thái: **${st.text}** • Còn lại: **${getRemainingText(found.expires_at)}**`,
                    0x00f2fe,
                    [{ name: "⚡ Hành Động", value: "Kiểm Tra Key", inline: true }]
                );
            });
        }

        function switchAdminSubTab(sub) {
            const map = { keys: "adminSubKeys", scripts: "adminSubScripts", apks: "adminSubApks", appearance: "adminSubAppearance", menustyle: "adminSubMenuStyle", tasks: "adminSubTasks", contacts: "adminSubContacts" };
            const btn = { keys: "subBtnKeys", scripts: "subBtnScripts", apks: "subBtnApks", appearance: "subBtnAppearance", menustyle: "subBtnMenuStyle", tasks: "subBtnTasks", contacts: "subBtnContacts" };
            Object.keys(map).forEach(t => {
                document.getElementById(map[t]).style.display = sub === t ? "block" : "none";
                document.getElementById(btn[t]).className = sub === t ? "btn btn-grad btn-sm" : "btn btn-ghost btn-sm";
            });
            if (sub === "scripts") {
                renderAdminScriptsList();
                updateAdminImgPreview("scriptThumbInput", "scriptThumbPreviewBox");
            }
            if (sub === "apks") {
                renderAdminApksList();
                updateAdminImgPreview("apkThumbInput", "apkThumbPreviewBox");
            }
            if (sub === "appearance") {
                document.getElementById("cfgUpdateEnabled").checked = taskConfig.updateEnabled !== false;
                document.getElementById("cfgUpdateAutoPopup").checked = taskConfig.updateAutoPopup !== false;
                document.getElementById("cfgUpdateVersion").value = taskConfig.updateVersion || "v3.5";
                document.getElementById("cfgUpdateDate").value = taskConfig.updateDate || "08/12/2026";
                document.getElementById("cfgUpdateTitle").value = taskConfig.updateTitle || "Cập Nhật Hệ Thống Mới Nhất";
                document.getElementById("cfgUpdateContent").value = taskConfig.updateContent || "";

                document.getElementById("cfgSiteNameInput").value = taskConfig.siteName || "DuyAh VNX";
                document.getElementById("cfgSiteSubInput").value = taskConfig.siteSub || "Script Hub • Auto Key • APK Store";
                document.getElementById("cfgSiteAvatarUrlInput").value = taskConfig.siteAvatarUrl || DEFAULT_THUMB;
                document.getElementById("cfgSiteFaviconUrlInput").value = taskConfig.siteFaviconUrl || "";
                document.getElementById("cfgShowVerifiedTick").checked = taskConfig.showVerifiedTick !== false;
                document.getElementById("cfgVerifiedBadgeStyle").value = taskConfig.verifiedBadgeStyle || "blue_star";
                document.getElementById("cfgMarqueeEnabled").checked = taskConfig.marqueeEnabled !== false;
                document.getElementById("cfgAnnouncementText").value = taskConfig.announcement || "";
                document.getElementById("cfgMarqueeBadge").value = taskConfig.marqueeBadge || "Thông Báo";
                document.getElementById("cfgMarqueeSpeed").value = taskConfig.marqueeSpeed || 24;
                document.getElementById("cfgMarqueeStyle").value = taskConfig.marqueeStyle || "white";
                document.getElementById("cfgTextColorPicker").value = taskConfig.textColor || "#ffffff";
                document.getElementById("cfgTextColorHex").value = taskConfig.textColor || "#ffffff";
                document.getElementById("cfgHeadingColorPicker").value = taskConfig.headingColor || "#ffffff";
                document.getElementById("cfgHeadingColorHex").value = taskConfig.headingColor || "#ffffff";
                document.getElementById("cfgTabColorPicker").value = taskConfig.tabColor || "#ffffff";
                document.getElementById("cfgTabColorHex").value = taskConfig.tabColor || "#ffffff";
                document.getElementById("cfgSubTextColorPicker").value = taskConfig.subTextColor || "#e2d9ff";
                document.getElementById("cfgSubTextColorHex").value = taskConfig.subTextColor || "#e2d9ff";
                document.getElementById("cfgCardColorPicker").value = taskConfig.cardColor || "#100b22";
                document.getElementById("cfgCardColorHex").value = taskConfig.cardColor || "#100b22";
                document.getElementById("cfgInputColorPicker").value = taskConfig.inputColor || "#0b071c";
                document.getElementById("cfgInputColorHex").value = taskConfig.inputColor || "#0b071c";
                document.getElementById("cfgBorderColorPicker").value = taskConfig.borderColor || "#f953c6";
                document.getElementById("cfgBorderColorHex").value = taskConfig.borderColor || "#f953c6";
                document.getElementById("cfgBgMode").value = taskConfig.bgMode || "default";
                document.getElementById("cfgBgUrl").value = taskConfig.bgUrl || "";
                const ov = taskConfig.bgOverlay !== undefined ? taskConfig.bgOverlay : 36;
                const cOp = taskConfig.cardOpacity !== undefined ? taskConfig.cardOpacity : 34;
                const iOp = taskConfig.inputOpacity !== undefined ? taskConfig.inputOpacity : 42;
                const gBlur = taskConfig.glassBlur !== undefined ? taskConfig.glassBlur : 14;
                const cRad = taskConfig.cardRadius !== undefined ? taskConfig.cardRadius : 24;
                document.getElementById("cfgBgOverlay").value = ov; document.getElementById("bgOverlayValLabel").textContent = ov + "%";
                document.getElementById("cfgCardOpacity").value = cOp; document.getElementById("cardOpacityValLabel").textContent = cOp + "%";
                document.getElementById("cfgInputOpacity").value = iOp; document.getElementById("inputOpacityValLabel").textContent = iOp + "%";
                document.getElementById("cfgGlassBlur").value = gBlur; document.getElementById("glassBlurValLabel").textContent = gBlur + "px";
                document.getElementById("cfgCardRadius").value = cRad; document.getElementById("cardRadiusValLabel").textContent = cRad + "px";
                document.getElementById("cfgHeadingFontPreset").value = taskConfig.headingFont || "modern";
                document.getElementById("cfgMarqueeFontPreset").value = taskConfig.marqueeFont || taskConfig.headingFont || "modern";
                document.getElementById("cfgBodyFontPreset").value = taskConfig.bodyFont || "modern";
                document.getElementById("cfgBorderFxEnabled").checked = taskConfig.borderFxEnabled !== false;
                document.getElementById("cfgParticlesFxEnabled").checked = taskConfig.particlesFxEnabled !== false;
                document.getElementById("cfgMusicEnabled").checked = taskConfig.musicEnabled !== false;
                document.getElementById("cfgMusicUrlInput").value = taskConfig.musicUrl || "";
                document.getElementById("cfgMusicTitleInput").value = taskConfig.musicTitle || "Nhạc Web";
                document.getElementById("cfgMaintenanceEnabled").checked = !!taskConfig.maintenanceEnabled;
                document.getElementById("cfgMaintenanceMsgInput").value = taskConfig.maintenanceMessage || "Hệ thống đang được cập nhật tính năng mới. Vui lòng quay lại sau!";
                toggleBgPreviewInput();
            }
            if (sub === "menustyle") {
                document.getElementById("cfgMenuBrandName").value = taskConfig.menuBrandName || "DuyAh VNX";
                document.getElementById("cfgMenuHubUrl").value = taskConfig.menuHubUrl || DEFAULT_HUB_URL;
                document.getElementById("cfgMenuBgUrl").value = taskConfig.menuBgUrl || "";
                document.getElementById("cfgMenuBgColorPicker").value = taskConfig.menuBgColor || "#0e1222";
                document.getElementById("cfgMenuBgColorHex").value = taskConfig.menuBgColor || "#0e1222";
                document.getElementById("cfgMenuAccentColorPicker").value = taskConfig.menuAccentColor || "#38bdf8";
                document.getElementById("cfgMenuAccentColorHex").value = taskConfig.menuAccentColor || "#38bdf8";
                const mShade = taskConfig.menuVideoShade !== undefined ? taskConfig.menuVideoShade : 44;
                const mBlend = taskConfig.menuBlendTrans !== undefined ? taskConfig.menuBlendTrans : 24;
                document.getElementById("cfgMenuVideoShade").value = mShade; document.getElementById("menuVideoShadeLabel").textContent = mShade + "%";
                document.getElementById("cfgMenuBlendTrans").value = mBlend; document.getElementById("menuBlendTransLabel").textContent = mBlend + "%";
                document.getElementById("cfgMenuEnableBlend").checked = taskConfig.menuEnableBlend !== false;
            }
            if (sub === "contacts") {
                draftContacts = JSON.parse(JSON.stringify(Array.isArray(taskConfig.contacts) ? taskConfig.contacts : DEFAULT_CONTACTS));
                document.getElementById("cfgContactInfoText").value = taskConfig.contactInfo || "";
                document.getElementById("cfgPartnerInfoText").value = taskConfig.partnerInfo || "";
                renderAdminContactsEditor();
            }
            if (sub === "tasks") {
                draftTasks = JSON.parse(JSON.stringify(taskConfig.tasks || DEFAULT_TASKS));
                document.getElementById("cfgFreeDuration").value = taskConfig.freeDuration || "1_day";
                document.getElementById("cfgFreeDevices").value = taskConfig.freeDevices || "1";
                document.getElementById("cfgWaitSeconds").value = taskConfig.waitSeconds || 60;
                document.getElementById("cfgCooldownMinutes").value = taskConfig.cooldownMinutes !== undefined ? taskConfig.cooldownMinutes : 30;
                document.getElementById("cfgWebhookUrl").value = taskConfig.webhookUrl || DEFAULT_DISCORD_WEBHOOK;
                document.getElementById("cfgWebhookNotifyEnabled").checked = taskConfig.webhookNotifyEnabled !== false;
                document.getElementById("cfgTargetHubUrl").value = taskConfig.targetHubUrl || DEFAULT_HUB_URL;
                renderAdminTaskEditor();
            }
        }

        function getValSafe(id, fb = "") {
            const el = document.getElementById(id);
            return el && typeof el.value === "string" ? el.value : fb;
        }
        function getBoolSafe(id, fb = true) {
            const el = document.getElementById(id);
            return el ? !!el.checked : fb;
        }

        function saveAppearanceToFirebase() {
            if (!isAdminLogged) {
                showToast("Bạn chưa đăng nhập Admin!", "error");
                return;
            }
            const updated = {
                updateEnabled: getBoolSafe("cfgUpdateEnabled", taskConfig.updateEnabled !== false),
                updateAutoPopup: getBoolSafe("cfgUpdateAutoPopup", taskConfig.updateAutoPopup !== false),
                updateVersion: (getValSafe("cfgUpdateVersion", taskConfig.updateVersion) || "v3.5").trim(),
                updateDate: (getValSafe("cfgUpdateDate", taskConfig.updateDate) || "").trim(),
                updateTitle: (getValSafe("cfgUpdateTitle", taskConfig.updateTitle) || "Cập Nhật Hệ Thống Mới Nhất").trim(),
                updateContent: (getValSafe("cfgUpdateContent", taskConfig.updateContent) || "").trim(),
                siteName: (getValSafe("cfgSiteNameInput", taskConfig.siteName) || "DuyAh VNX").trim(),
                siteSub: (getValSafe("cfgSiteSubInput", taskConfig.siteSub) || "Script Hub • Auto Key • APK Store").trim(),
                siteAvatarUrl: (getValSafe("cfgSiteAvatarUrlInput", taskConfig.siteAvatarUrl) || DEFAULT_THUMB).trim(),
                siteFaviconUrl: getValSafe("cfgSiteFaviconUrlInput", taskConfig.siteFaviconUrl).trim(),
                showVerifiedTick: getBoolSafe("cfgShowVerifiedTick", taskConfig.showVerifiedTick !== false),
                verifiedBadgeStyle: getValSafe("cfgVerifiedBadgeStyle", taskConfig.verifiedBadgeStyle || "blue_star"),
                marqueeEnabled: getBoolSafe("cfgMarqueeEnabled", taskConfig.marqueeEnabled !== false),
                announcement: getValSafe("cfgAnnouncementText", taskConfig.announcement).trim(),
                marqueeBadge: (getValSafe("cfgMarqueeBadge", taskConfig.marqueeBadge) || "Thông Báo").trim(),
                marqueeSpeed: parseInt(getValSafe("cfgMarqueeSpeed", taskConfig.marqueeSpeed)) || 24,
                marqueeStyle: getValSafe("cfgMarqueeStyle", taskConfig.marqueeStyle || "white"),
                textColor: (getValSafe("cfgTextColorHex", taskConfig.textColor) || "#ffffff").trim(),
                headingColor: (getValSafe("cfgHeadingColorHex", taskConfig.headingColor) || "#ffffff").trim(),
                tabColor: (getValSafe("cfgTabColorHex", taskConfig.tabColor) || "#ffffff").trim(),
                subTextColor: (getValSafe("cfgSubTextColorHex", taskConfig.subTextColor) || "#e2d9ff").trim(),
                cardColor: (getValSafe("cfgCardColorHex", taskConfig.cardColor) || "#100b22").trim(),
                inputColor: (getValSafe("cfgInputColorHex", taskConfig.inputColor) || "#0b071c").trim(),
                borderColor: (getValSafe("cfgBorderColorHex", taskConfig.borderColor) || "#f953c6").trim(),
                bgMode: getValSafe("cfgBgMode", taskConfig.bgMode || "default"),
                bgUrl: getValSafe("cfgBgUrl", taskConfig.bgUrl).trim(),
                bgOverlay: parseInt(getValSafe("cfgBgOverlay", taskConfig.bgOverlay)) || 36,
                cardOpacity: parseInt(getValSafe("cfgCardOpacity", taskConfig.cardOpacity)) || 34,
                inputOpacity: parseInt(getValSafe("cfgInputOpacity", taskConfig.inputOpacity)) || 42,
                headingFont: getValSafe("cfgHeadingFontPreset", taskConfig.headingFont || "modern"),
                marqueeFont: getValSafe("cfgMarqueeFontPreset", taskConfig.marqueeFont || "modern"),
                bodyFont: getValSafe("cfgBodyFontPreset", taskConfig.bodyFont || "modern"),
                borderFxEnabled: getBoolSafe("cfgBorderFxEnabled", taskConfig.borderFxEnabled !== false),
                particlesFxEnabled: getBoolSafe("cfgParticlesFxEnabled", taskConfig.particlesFxEnabled !== false),
                glassBlur: parseInt(getValSafe("cfgGlassBlur", taskConfig.glassBlur)) || 14,
                cardRadius: parseInt(getValSafe("cfgCardRadius", taskConfig.cardRadius)) || 24,
                musicEnabled: getBoolSafe("cfgMusicEnabled", taskConfig.musicEnabled !== false),
                musicUrl: getValSafe("cfgMusicUrlInput", taskConfig.musicUrl).trim(),
                musicTitle: (getValSafe("cfgMusicTitleInput", taskConfig.musicTitle) || "Nhạc Web").trim(),
                maintenanceEnabled: getBoolSafe("cfgMaintenanceEnabled", !!taskConfig.maintenanceEnabled),
                maintenanceMessage: (getValSafe("cfgMaintenanceMsgInput", taskConfig.maintenanceMessage) || "Hệ thống đang được cập nhật tính năng mới. Vui lòng quay lại sau!").trim()
            };
            taskConfig = Object.assign(taskConfig, updated);
            applyGlobalAppearance();
            showToast("Đang lưu cấu hình giao diện & Update...", "info");
            db.ref("settings/getkey").update(updated)
                .then(() => showToast("Đã lưu & đồng bộ giao diện, Update cho tất cả mọi người!", "success"))
                .catch(err => showToast("Lỗi lưu Firebase: " + (err && err.message ? err.message : "Kiểm tra kết nối"), "error"));
        }

        function saveMenuStyleToFirebase() {
            if (!isAdminLogged) return;
            const updated = {
                menuBrandName: document.getElementById("cfgMenuBrandName").value.trim() || "DuyAh VNX",
                menuHubUrl: document.getElementById("cfgMenuHubUrl").value.trim() || DEFAULT_HUB_URL,
                menuBgUrl: document.getElementById("cfgMenuBgUrl").value.trim(),
                menuBgColor: (document.getElementById("cfgMenuBgColorHex").value || "#0e1222").trim(),
                menuAccentColor: (document.getElementById("cfgMenuAccentColorHex").value || "#38bdf8").trim(),
                menuVideoShade: parseInt(document.getElementById("cfgMenuVideoShade").value) || 44,
                menuBlendTrans: parseInt(document.getElementById("cfgMenuBlendTrans").value) || 24,
                menuEnableBlend: document.getElementById("cfgMenuEnableBlend").checked
            };
            taskConfig = Object.assign(taskConfig, updated);
            Promise.all([db.ref("settings/getkey").update(updated), db.ref("settings/hub_url").set(updated.menuHubUrl)])
                .then(() => showToast("Đã lưu cấu hình Menu Script!", "success"));
        }

        function listenAdminData() {
            db.ref("keys").on("value", snap => {
                allKeys = []; snap.forEach(c => { const v = c.val(); v.id = c.key; allKeys.push(v); });
                allKeys.sort((a, b) => new Date(b.created_at || 0) - new Date(a.created_at || 0));
                document.getElementById("statTotal").textContent = allKeys.length;
                document.getElementById("statUsed").textContent = allKeys.filter(k => k.status === "used").length;
                document.getElementById("statUnused").textContent = allKeys.filter(k => k.status === "unused").length;
                document.getElementById("statBad").textContent = allKeys.filter(k => k.status === "banned" || (k.expires_at && new Date(k.expires_at) < new Date())).length;
                renderAdminKeysTable();
            });
        }

        function extendKeyByDays(id, extraDays) {
            if (!isAdminLogged) return;
            const k = allKeys.find(x => x.id === id); if (!k) return;
            const baseTime = (k.expires_at && new Date(k.expires_at) > new Date()) ? new Date(k.expires_at).getTime() : Date.now();
            const nextExp = new Date(baseTime + extraDays * 86400000).toISOString();
            db.ref("keys/" + id).update({ expires_at: nextExp }).then(() => {
                showToast(`Đã gia hạn +${extraDays} ngày cho ${k.license_key}!`, "success");
                sendDiscordKeyLog("⏳ Gia Hạn Key", `Key: \`${k.license_key}\` + **${extraDays} ngày**`, 0xffbe0b);
            });
        }

        function resetKeyDevicesAndUses(id) {
            if (!isAdminLogged) return;
            const k = allKeys.find(x => x.id === id); if (!k) return;
            db.ref("keys/" + id).update({ used_count: 0, devices_list: null, status: k.status === "used" ? "unused" : k.status }).then(() => {
                showToast(`Đã reset cho ${k.license_key}!`, "success");
                sendDiscordKeyLog("🔄 Reset Key", `Key: \`${k.license_key}\` đã được reset.`, 0x00f2fe);
            });
        }

        function toggleBanKey(id) {
            if (!isAdminLogged) return;
            const k = allKeys.find(x => x.id === id); if (!k) return;
            const isBanned = k.status === "banned";
            let reason = "";
            if (!isBanned) {
                const inputReason = prompt(`Nhập lý do BAN key ${k.license_key} (có thể để trống):`, k.ban_reason || "Vi phạm / hết hạn / thu hồi");
                if (inputReason === null) return;
                reason = inputReason.trim();
            }
            const nextStatus = isBanned ? (k.prev_status || "unused") : "banned";
            const updates = { status: nextStatus, ban_reason: isBanned ? "" : reason };
            if (!isBanned) updates.prev_status = k.status || "unused";
            db.ref("keys/" + id).update(updates).then(() => {
                showToast(isBanned ? `Đã MỞ BAN ${k.license_key}!` : `Đã BAN ${k.license_key}!`, isBanned ? "success" : "error");
                const detailLine = (!isBanned && reason) ? `\nLý do: **${reason}**` : "";
                sendDiscordKeyLog(isBanned ? "🔓 Mở Ban Key" : "🔨 Ban Key", `Key: \`${k.license_key}\` → **${isBanned ? "MỞ BAN" : "BỊ BAN"}**${detailLine}`, isBanned ? 0x00f5a0 : 0xff3b6b);
            });
        }

        function openBillByKeyId(id) { const item = allKeys.find(x => x.id === id); if (item) openBillModal(item); }
        function deleteKeyById(id) {
            if (!isAdminLogged || !id) return;
            const k = allKeys.find(x => x.id === id);
            db.ref("keys/" + id).remove().then(() => {
                showToast("Đã xóa key!", "info");
                sendDiscordKeyLog("🗑️ Xóa Key", `Đã xóa key: \`${k ? k.license_key : id}\``, 0xff3b6b);
            });
        }

        function renderAdminKeysTable() {
            const kw = ((document.getElementById("adminSearchKey") || {}).value || "").trim().toLowerCase();
            const stFilter = (document.getElementById("adminFilterKeyStatus") || {}).value || "ALL";
            const list = allKeys.filter(k => (!kw || (k.license_key || "").toLowerCase().includes(kw) || (k.note || "").toLowerCase().includes(kw)) && (stFilter === "ALL" || k.status === stFilter));
            document.getElementById("adminKeysBody").innerHTML = list.map((k, i) => {
                const st = getKeyStatusObj(k), isBanned = k.status === "banned";
                return `<tr><td>${i + 1}</td><td><div class="mono-key">${k.license_key}</div>${k.note ? `<div style="font-size:0.68rem; color:var(--text-sub);">${k.note}</div>` : ''}${(k.status === 'banned' && k.ban_reason) ? `<div style="font-size:0.68rem; color:#ff9ab3;">Lý do: ${k.ban_reason}</div>` : ''}</td><td>${getDurationLabel(k.duration)}</td><td>${getRemainingText(k.expires_at)}</td><td>${getUsesText(k)}</td><td><span class="badge ${st.cls}">${st.text}</span></td><td style="font-size:0.74rem;">${formatDateTimeVN(k.created_at)}</td><td><div style="display:flex; gap:4px; flex-wrap:nowrap;"><button class="btn btn-cyan btn-sm" onclick="openBillByKeyId('${k.id}')">Bill</button><button class="btn btn-ghost btn-sm" onclick="extendKeyByDays('${k.id}', 7)">+7d</button><button class="btn btn-ghost btn-sm" onclick="resetKeyDevicesAndUses('${k.id}')">Reset</button><button class="btn ${isBanned ? 'btn-mint' : 'btn-gold'} btn-sm" onclick="toggleBanKey('${k.id}')">${isBanned ? 'Mở Ban' : 'Ban'}</button><button class="btn btn-danger btn-sm" onclick="deleteKeyById('${k.id}')">Xóa</button></div></td></tr>`;
            }).join("") || `<tr><td colspan="8" style="text-align:center; padding:20px;">Không có key nào phù hợp</td></tr>`;
        }

        function adminCreateKey() {
            const key = document.getElementById("adminCustomKey").value.trim().toUpperCase() || generateKeyCode();
            const dur = document.getElementById("adminKeyDuration").value, devs = document.getElementById("adminKeyDevices").value, maxUses = document.getElementById("adminKeyMaxUses").value;
            const note = document.getElementById("adminKeyNote").value.trim() || "Admin";
            const now = new Date(), days = getDurationDays(dur);
            const expires_at = (dur !== "lifetime" && days !== Infinity) ? new Date(now.getTime() + days * 86400000).toISOString() : null;
            const payload = { license_key: key, status: "unused", duration: dur, devices: devs, max_uses: maxUses, used_count: 0, note, created_at: now.toISOString(), expires_at };
            db.ref("keys").push(payload).then(() => {
                document.getElementById("adminCustomKey").value = "";
                openBillModal(payload);
                showToast("Đã tạo key!", "success");
                sendDiscordKeyLog("➕ Admin Tạo Key", `Key: \`${key}\`\nGói: **${getDurationLabel(dur)}** | Máy: **${devs}** | Lượt: **${maxUses}**`, 0x00f5a0);
            });
        }
        function adminDeleteAllKeys() { if (confirm("Xóa tất cả key?")) db.ref("keys").remove(); }

        async function adminCreateBulkKeys() {
            const count = parseInt(document.getElementById("bulkKeyCount").value) || 10;
            const dur = document.getElementById("adminKeyDuration").value, devs = document.getElementById("adminKeyDevices").value, maxUses = document.getElementById("adminKeyMaxUses").value;
            const now = new Date(), days = getDurationDays(dur);
            const expires_at = (dur !== "lifetime" && days !== Infinity) ? new Date(now.getTime() + days * 86400000).toISOString() : null;
            const list = [];
            for (let i = 0; i < count; i++) {
                const c = generateKeyCode(); list.push(c);
                await db.ref("keys").push({ license_key: c, status: "unused", duration: dur, devices: devs, max_uses: maxUses, used_count: 0, note: "Bulk", created_at: now.toISOString(), expires_at });
            }
            copyTextSafe(list.join("\n"), `Đã tạo & copy ${count} key!`);
            sendDiscordKeyLog("📦 Tạo Hàng Loạt Key", `Số lượng: **${count} key** (${getDurationLabel(dur)}, lượt: ${maxUses})`, 0x00f2fe);
        }

        function exportSystemBackupJson() {
            const blob = new Blob([JSON.stringify({ settings: taskConfig, keys: allKeys, scripts: allScripts, apks: allApks }, null, 2)], { type: "application/json" });
            const a = document.createElement("a"); a.href = URL.createObjectURL(blob); a.download = `DuyAhVNX_Backup_${Date.now()}.json`; a.click();
        }
        function importSystemBackupJson(e) {
            const f = e.target.files && e.target.files[0]; if (!f) return;
            const r = new FileReader();
            r.onload = async ev => {
                try {
                    const p = JSON.parse(ev.target.result);
                    if (p.settings) await db.ref("settings/getkey").set(p.settings);
                    if (Array.isArray(p.scripts)) for (const s of p.scripts) { const c = Object.assign({}, s); delete c.id; await db.ref("scripts").push(c); }
                    if (Array.isArray(p.apks)) for (const a of p.apks) { const c = Object.assign({}, a); delete c.id; await db.ref("apks").push(c); }
                    showToast("Đã khôi phục JSON!", "success");
                } catch (err) { showToast("File JSON lỗi!", "error"); }
            };
            r.readAsText(f);
        }

        function seedDefaultScriptsToFirebase() {
            if (!isAdminLogged) return;
            Promise.all(DEFAULT_SCRIPTS_SEED.map(item => db.ref("scripts").push(Object.assign({ created_at: new Date().toISOString() }, item))))
                .then(() => showToast("Đã nạp 2 mẫu Script!", "success"));
        }

        function saveScriptItemToFirebase() {
            if (!isAdminLogged) return;
            const editId = document.getElementById("editScriptFirebaseId").value.trim();
            const title = document.getElementById("scriptTitleInput").value.trim();
            const category = document.getElementById("scriptCategoryInput").value;
            const version = document.getElementById("scriptVersionInput").value.trim() || "v1.0";
            const status = document.getElementById("scriptStatusInput").value;
            const thumbnail = normalizeImgUrl(document.getElementById("scriptThumbInput").value);
            const rawCode = String(document.getElementById("scriptRawUrlInput").value || "").replace(/\r\n/g, "\n").trim();
            const videoUrl = document.getElementById("scriptVideoUrlInput").value.trim();
            const desc = document.getElementById("scriptDescInput").value.trim();
            if (!title || !rawCode) return showToast("Nhập Tên Script và Đoạn Code Lua!", "error");

            const existing = editId ? allScripts.find(s => s.id === editId) : null;
            const payload = {
                title, category, version, status, thumbnail,
                link_type: "raw_code",
                raw_url: rawCode,
                video_url: videoUrl,
                desc,
                copies: existing ? (existing.copies || 0) : 0,
                created_at: existing ? (existing.created_at || new Date().toISOString()) : new Date().toISOString()
            };
            (editId ? db.ref("scripts/" + editId).update(payload) : db.ref("scripts").push(payload)).then(() => {
                resetScriptAdminForm();
                showToast("Đã lưu Script!", "success");
            });
        }
        function toggleQuickScriptMaint(id) {
            if (!isAdminLogged) return;
            const sc = allScripts.find(s => s.id === id); if (!sc) return;
            const nextStatus = sc.status === "maint" ? "active" : "maint";
            db.ref("scripts/" + id).update({ status: nextStatus }).then(() => showToast(nextStatus === "maint" ? "Đã DỪNG HĐ Script!" : "Đã MỞ LẠI Script!", "info"));
        }
        function editScriptItem(id) {
            const sc = allScripts.find(s => s.id === id); if (!sc) return;
            document.getElementById("editScriptFirebaseId").value = sc.id;
            document.getElementById("scriptTitleInput").value = sc.title || "";
            document.getElementById("scriptCategoryInput").value = sc.category || "Blox Fruits";
            document.getElementById("scriptVersionInput").value = sc.version || "";
            document.getElementById("scriptStatusInput").value = sc.status || "active";
            document.getElementById("scriptThumbInput").value = sc.thumbnail || "";
            updateAdminImgPreview("scriptThumbInput", "scriptThumbPreviewBox");
            document.getElementById("scriptRawUrlInput").value = sc.raw_url || "";
            document.getElementById("scriptVideoUrlInput").value = sc.video_url || "";
            document.getElementById("scriptDescInput").value = sc.desc || "";
            document.getElementById("scriptFormHeading").textContent = "✏️ Đang Sửa: " + sc.title;
            document.getElementById("scriptSaveBtnText").textContent = "LƯU THAY ĐỔI SCRIPT";
            document.getElementById("cancelEditScriptBtn").style.display = "inline-flex";
        }
        function resetScriptAdminForm() {
            document.getElementById("editScriptFirebaseId").value = "";
            ["scriptTitleInput", "scriptVersionInput", "scriptThumbInput", "scriptRawUrlInput", "scriptVideoUrlInput", "scriptDescInput"].forEach(id => document.getElementById(id).value = "");
            updateAdminImgPreview("scriptThumbInput", "scriptThumbPreviewBox");
            document.getElementById("scriptFormHeading").textContent = "➕ Đăng Script Mới Lên Shop";
            document.getElementById("scriptSaveBtnText").textContent = "ĐĂNG SCRIPT LÊN SHOP";
            document.getElementById("cancelEditScriptBtn").style.display = "none";
        }
        function deleteScriptItem(id) { if (confirm("Xóa Script này?")) db.ref("scripts/" + id).remove().then(() => showToast("Đã xóa Script!", "info")); }
        function renderAdminScriptsList() {
            const box = document.getElementById("adminScriptsListContainer"); if (!box) return;
            if (!allScripts.length) { box.innerHTML = `<div style="text-align:center; color:var(--text-sub); padding:24px;">Danh sách trống.</div>`; return; }
            box.innerHTML = allScripts.map(sc => `<div class="device-row"><div><b>${sc.title}</b> (${sc.version || 'v1.0'})</div><div style="display:flex; gap:6px;"><button class="btn btn-gold btn-sm" onclick="toggleQuickScriptMaint('${sc.id}')">${sc.status === 'maint' ? 'Mở Lại' : 'Dừng HĐ'}</button><button class="btn btn-cyan btn-sm" onclick="editScriptItem('${sc.id}')">Sửa</button><button class="btn btn-danger btn-sm" onclick="deleteScriptItem('${sc.id}')">Xóa</button></div></div>`).join("");
        }

        function toggleApkBypassFields() {
            const req = document.getElementById("apkRequireBypassInput").checked, mode = document.getElementById("apkBypassModeInput").value;
            document.getElementById("apkBypassConfigFields").style.display = req ? "block" : "none";
            document.getElementById("apkShortlinkUrlWrap").style.display = (req && mode === "shortlink") ? "block" : "none";
            document.getElementById("apkBypassWaitWrap").style.display = (req && mode === "countdown") ? "block" : "none";
        }
        function saveApkToFirebase() {
            if (!isAdminLogged) return;
            const editId = document.getElementById("editApkFirebaseId").value.trim(), title = document.getElementById("apkTitleInput").value.trim();
            let directUrl = document.getElementById("apkDirectUrlInput").value.trim();
            if (!title || !directUrl) return showToast("Nhập Tên APK và Link Tải!", "error");
            if (!/^https?:\/\//i.test(directUrl)) directUrl = "https://" + directUrl;
            const existing = editId ? allApks.find(a => a.id === editId) : null;
            const payload = { title, version: document.getElementById("apkVersionInput").value.trim() || "v1.0", size: document.getElementById("apkSizeInput").value.trim() || "N/A", status: document.getElementById("apkStatusInput").value, category: document.getElementById("apkCategoryInput").value, thumbnail: normalizeImgUrl(document.getElementById("apkThumbInput").value), direct_url: directUrl, video_url: document.getElementById("apkVideoUrlInput").value.trim(), require_bypass: document.getElementById("apkRequireBypassInput").checked, bypass_mode: document.getElementById("apkBypassModeInput").value, shortlink_url: document.getElementById("apkShortlinkUrlInput").value.trim(), bypass_seconds: parseInt(document.getElementById("apkBypassSecondsInput").value) || 20, desc: document.getElementById("apkDescInput").value.trim(), downloads: existing ? (existing.downloads || 0) : 0, created_at: existing ? (existing.created_at || new Date().toISOString()) : new Date().toISOString() };
            (editId ? db.ref("apks/" + editId).update(payload) : db.ref("apks").push(payload)).then(() => { resetApkAdminForm(); showToast("Đã lưu APK!", "success"); });
        }
        function editApkItem(id) {
            const apk = allApks.find(a => a.id === id); if (!apk) return;
            document.getElementById("editApkFirebaseId").value = apk.id; document.getElementById("apkTitleInput").value = apk.title || "";
            document.getElementById("apkVersionInput").value = apk.version || ""; document.getElementById("apkSizeInput").value = apk.size || "";
            document.getElementById("apkStatusInput").value = apk.status || "active"; document.getElementById("apkCategoryInput").value = apk.category || "Roblox Executor";
            document.getElementById("apkThumbInput").value = apk.thumbnail || ""; updateAdminImgPreview("apkThumbInput", "apkThumbPreviewBox");
            document.getElementById("apkDirectUrlInput").value = apk.direct_url || "";
            document.getElementById("apkVideoUrlInput").value = apk.video_url || ""; document.getElementById("apkRequireBypassInput").checked = !!apk.require_bypass;
            document.getElementById("apkBypassModeInput").value = apk.bypass_mode || "shortlink"; document.getElementById("apkShortlinkUrlInput").value = apk.shortlink_url || "";
            document.getElementById("apkBypassSecondsInput").value = apk.bypass_seconds || 20; document.getElementById("apkDescInput").value = apk.desc || "";
            toggleApkBypassFields(); document.getElementById("apkFormHeading").textContent = "✏️ Chỉnh Sửa APK"; document.getElementById("apkSaveBtnText").textContent = "LƯU THAY ĐỔI APK";
            document.getElementById("cancelEditApkBtn").style.display = "inline-flex";
        }
        function resetApkAdminForm() {
            document.getElementById("editApkFirebaseId").value = "";
            ["apkTitleInput", "apkVersionInput", "apkSizeInput", "apkThumbInput", "apkDirectUrlInput", "apkVideoUrlInput", "apkShortlinkUrlInput", "apkDescInput"].forEach(id => document.getElementById(id).value = "");
            updateAdminImgPreview("apkThumbInput", "apkThumbPreviewBox");
            document.getElementById("apkRequireBypassInput").checked = false; toggleApkBypassFields();
            document.getElementById("apkFormHeading").textContent = "➕ Đăng File APK / Mod Mới"; document.getElementById("apkSaveBtnText").textContent = "ĐĂNG FILE APK LÊN KHO";
            document.getElementById("cancelEditApkBtn").style.display = "none";
        }
        function deleteApkItemById(id) { if (isAdminLogged && id) db.ref("apks/" + id).remove().then(() => showToast("Đã xóa APK!", "info")); }
        function renderAdminApksList() {
            const box = document.getElementById("adminApksListContainer"); if (!box) return;
            box.innerHTML = allApks.map(apk => `<div class="device-row"><div><b>${apk.title}</b> (${apk.version || 'v1.0'})</div><div style="display:flex; gap:6px;"><button class="btn btn-cyan btn-sm" onclick="editApkItem('${apk.id}')">Sửa</button><button class="btn btn-danger btn-sm" onclick="deleteApkItemById('${apk.id}')">Xóa</button></div></div>`).join("") || `<div style="color:var(--text-sub); text-align:center; padding:20px;">Chưa có APK nào.</div>`;
        }

        function renderAdminTaskEditor() {
            document.getElementById("adminTaskEditorContainer").innerHTML = draftTasks.map((t, i) => `<div class="device-row"><div><b>${t.title}</b> <span class="badge badge-unused">${getTaskTypeLabel(t.icon)}</span><div style="font-size:0.72rem; color:var(--cyber-cyan);">${t.url}</div></div><button class="btn btn-danger btn-sm" onclick="removeDraftTaskByIndex(${i})">Xóa</button></div>`).join("");
        }
        function removeDraftTaskByIndex(i) { draftTasks.splice(i, 1); renderAdminTaskEditor(); }
        function addTaskToConfig() {
            const title = document.getElementById("newTaskTitleInput").value.trim(); let url = document.getElementById("newTaskUrlInput").value.trim();
            if (!title || !url) return showToast("Nhập đủ tên nhiệm vụ và link!", "error");
            if (!/^https?:\/\//i.test(url)) url = "https://" + url;
            draftTasks.push({ title, url, icon: document.getElementById("newTaskIconInput").value });
            document.getElementById("newTaskTitleInput").value = ""; document.getElementById("newTaskUrlInput").value = "";
            renderAdminTaskEditor();
        }
        function saveTaskConfigToFirebase() {
            const hubUrl = document.getElementById("cfgTargetHubUrl").value.trim() || DEFAULT_HUB_URL;
            const whUrl = document.getElementById("cfgWebhookUrl").value.trim(), whEnabled = document.getElementById("cfgWebhookNotifyEnabled").checked;
            taskConfig.webhookUrl = whUrl; taskConfig.webhookNotifyEnabled = whEnabled;
            db.ref("settings/getkey").update({ tasks: draftTasks, freeDuration: document.getElementById("cfgFreeDuration").value, freeDevices: document.getElementById("cfgFreeDevices").value, waitSeconds: parseInt(document.getElementById("cfgWaitSeconds").value) || 60, cooldownMinutes: parseInt(document.getElementById("cfgCooldownMinutes").value) || 0, webhookUrl: whUrl, webhookNotifyEnabled: whEnabled, targetHubUrl: hubUrl })
                .then(() => showToast("Đã lưu cấu hình nhiệm vụ & Discord!", "success"));
        }
        async function testDiscordWebhook() {
            const u = document.getElementById("cfgWebhookUrl").value.trim();
            if (!u.startsWith("https://discord.com/api/webhooks/")) return showToast("Webhook không hợp lệ!", "error");
            const info = await getClientTelemetry();
            await fetch(u, {
                method: "POST",
                headers: { "Content-Type": "application/json" },
                body: JSON.stringify({
                    embeds: [{
                        title: "✅ Test Webhook DuyAh VNX Thành Công!",
                        color: 0x00f5a0,
                        fields: [
                            { name: "📱 Thiết Bị Test", value: info.device, inline: true },
                            { name: "📍 Khu Vực Test", value: `${info.location} (IP: \`${info.ip}\`)`, inline: true }
                        ]
                    }]
                })
            });
            showToast("Đã gửi test Discord kèm thông tin thiết bị!", "success");
        }

        function renderFooterContactsAndPartner() {
            const list = Array.isArray(taskConfig.contacts) && taskConfig.contacts.length ? taskConfig.contacts : DEFAULT_CONTACTS;
            document.getElementById("footerContactIconsRow").innerHTML = list.map(c => `<a href="${c.url || '#'}" target="_blank" class="contact-icon-btn"><span class="contact-icon-circle" style="background:#1c1438; color:var(--cyber-cyan);"><i class="fas fa-link"></i></span><span>${c.label || c.app}</span></a>`).join("");
            if (taskConfig.contactInfo) document.getElementById("displayContactInfoText").textContent = taskConfig.contactInfo;
            if (taskConfig.partnerInfo) document.getElementById("displayPartnerInfoText").textContent = taskConfig.partnerInfo;
        }
        function renderAdminContactsEditor() {
            document.getElementById("adminContactsListBox").innerHTML = draftContacts.map((c, i) => `<div class="device-row"><div><b>${c.label || c.app}</b> • ${c.url}</div><button class="btn btn-danger btn-sm" onclick="removeDraftContactByIndex(${i})">Xóa</button></div>`).join("");
        }
        function removeDraftContactByIndex(i) { draftContacts.splice(i, 1); renderAdminContactsEditor(); }
        function addAdminContactItem() {
            const app = document.getElementById("newContactAppSelect").value, label = document.getElementById("newContactLabelInput").value.trim();
            let url = document.getElementById("newContactUrlInput").value.trim();
            if (!url) return; if (!/^https?:\/\//i.test(url)) url = "https://" + url;
            draftContacts.push({ app, label, url });
            document.getElementById("newContactLabelInput").value = ""; document.getElementById("newContactUrlInput").value = "";
            renderAdminContactsEditor();
        }
        function saveContactsAndPartnerToFirebase() {
            const cInfo = document.getElementById("cfgContactInfoText").value.trim(), pInfo = document.getElementById("cfgPartnerInfoText").value.trim();
            taskConfig.contacts = draftContacts.slice(); taskConfig.contactInfo = cInfo; taskConfig.partnerInfo = pInfo;
            renderFooterContactsAndPartner();
            db.ref("settings/getkey").update({ contacts: taskConfig.contacts, contactInfo: cInfo, partnerInfo: pInfo }).then(() => showToast("Đã lưu Liên Hệ & Hợp Tác!", "success"));
        }

        db.ref("settings/getkey").on("value", snap => {
            const d = snap.val();
            if (d && typeof d === "object") {
                taskConfig = Object.assign(taskConfig, d);
                const mInp = document.getElementById("cfgMusicUrlInput");
                if (mInp && document.activeElement !== mInp && typeof d.musicUrl === "string") {
                    mInp.value = d.musicUrl;
                }
                const mTitleInp = document.getElementById("cfgMusicTitleInput");
                if (mTitleInp && document.activeElement !== mTitleInp && typeof d.musicTitle === "string") {
                    mTitleInp.value = d.musicTitle;
                }
                const bgModeSel = document.getElementById("cfgBgMode");
                if (bgModeSel && document.activeElement !== bgModeSel && typeof d.bgMode === "string") {
                    bgModeSel.value = d.bgMode;
                }
                const bgUrlInp = document.getElementById("cfgBgUrl");
                if (bgUrlInp && document.activeElement !== bgUrlInp && typeof d.bgUrl === "string") {
                    bgUrlInp.value = d.bgUrl;
                }
                toggleBgPreviewInput();
            }
            applyGlobalAppearance();
            renderFooterContactsAndPartner();
            document.getElementById("descWaitSec").textContent = (taskConfig.waitSeconds || 60) + " giây";
            document.getElementById("chipWaitText").textContent = (taskConfig.waitSeconds || 60) + "s";
            document.getElementById("metaFreeDuration").textContent = getDurationLabel(taskConfig.freeDuration);
            document.getElementById("metaFreeDevices").textContent = taskConfig.freeDevices === "unlimited" ? "Không Giới Hạn" : ((taskConfig.freeDevices || 1) + " Máy");
            loadGetKeyProgressState();
            checkUrlBypassCallbackOnLoad();
            renderPublicTaskWall();
        });

        db.ref("scripts").on("value", snap => {
            allScripts = [];
            snap.forEach(c => { const v = c.val(); v.id = c.key; allScripts.push(v); });
            allScripts.sort((a, b) => new Date(b.created_at || 0) - new Date(a.created_at || 0));
            renderPublicScriptsStore();
            if (isAdminLogged) renderAdminScriptsList();
        });

        db.ref("apks").on("value", snap => {
            allApks = [];
            snap.forEach(c => { const v = c.val(); v.id = c.key; allApks.push(v); });
            allApks.sort((a, b) => new Date(b.created_at || 0) - new Date(a.created_at || 0));
            document.getElementById("navApkCount").textContent = allApks.length;
            document.getElementById("bnavApkCount").textContent = allApks.length;
            document.getElementById("statTotalApks").textContent = allApks.length;
            document.getElementById("subTabApkCount").textContent = allApks.length;
            renderPublicApkStore();
            if (isAdminLogged) renderAdminApksList();
        });

        window.addEventListener("load", () => {
            if (localStorage.getItem("duyah_guide_collapsed") === "1") {
                const gGrid = document.getElementById("quickGuideStepsGrid");
                const gLbl = document.getElementById("quickGuideToggleLabel");
                if (gGrid) gGrid.style.display = "none";
                if (gLbl) gLbl.textContent = "Mở Hướng Dẫn";
            }
            loadGetKeyProgressState();
            checkUrlBypassCallbackOnLoad();
            applyGlobalAppearance();
            renderPublicScriptsStore();
            renderPublicTaskWall();
            renderFooterContactsAndPartner();
            updateLiquidNavPills("scripts");
            initLiquidTouchSlide(document.getElementById("desktopLiquidNav"), document.getElementById("desktopLiquidPill"), ".nav-btn", 5);
            initLiquidTouchSlide(document.getElementById("mobileLiquidGrid"), document.getElementById("mobileLiquidPill"), ".bnav-item", 0);
            window.addEventListener("resize", () => {
                const activeBtn = document.querySelector("#desktopLiquidNav .nav-btn.active") || document.querySelector("#mobileLiquidGrid .bnav-item.active");
                updateLiquidNavPills(activeBtn ? activeBtn.dataset.tab : "scripts");
            });
            if (localStorage.getItem("duyah_admin_auth") === "1") {
                isAdminLogged = true;
                const fLbl = document.getElementById("footerAdminLabel"); if (fLbl) fLbl.textContent = "Quản Trị (Đã Đăng Nhập)";
                applyMaintenanceModeUI();
                listenAdminData();
            }
        });
    </script>
</body>
</html>
