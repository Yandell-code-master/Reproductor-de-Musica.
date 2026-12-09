# Reproductor-de-Musica

Reproductor de música (basado en Lark Player, `com.dywx.larkplayer` v2027.3.7, APKPure XAPK) con ingeniería inversa aplicada para **quitar anuncios manteniendo la funcionalidad**.

## Contenido del repo

- `dist/LarkPlayer-noads.xapk`: XAPK final (base parcheado + splits originales) firmado con la misma clave debug. **Recomendado para instalar**.
- `dist/LarkPlayer-noads-aligned-debugSigned.apk`: solo el APK base parcheado (puede no ser compatible en algunos dispositivos).
- `.opencode/skills/reverse-engineer-anything/`: skill de OpenCode para análisis con REA.
- `scripts/`: utilidades REA (`rea-session.py`, `rea-view.py`, `setup-rea-tools.ps1`, `setup-rea-tools.sh`).
- `opencode.jsonc`: configuración MCP de REA para OpenCode.

## Qué se analizó (resumen)

- Paquete: `com.dywx.larkplayer` (minSdk 25, targetSdk 36).
- Señales de ads observadas: AdMob/Google Mobile Ads, Meta Audience Network, Pangle/ByteDance, Vungle, Mintegral (ref.), OM SDK, POB/MRAID.
- Componentes propios de ads: `com.dywx.ads.*` y `com.dywx.larkplayer.feature.ads.*` (splash/interstitial/banner).

## Parches aplicados (base APK)

- `SplashAdActivity$a.tryShowSplash(...)` -> no-op (bloquea lanzamiento de splash ad).
- `SplashAdActivity.n0(...)` -> `finish()` inmediato (respaldo).
- `InterstitialAd.loadAd/showAd/preloadAdResources` -> no-op.
- `feature.ads.banner.load.a.f(...)` -> no-op.
- `feature.ads.banner.load.b.a(Context)` -> no-op.
- `feature.ads.banner.load.req.a.a(Context,...)` -> no-op.
- `feature.ads.adview.AdView.f(int,boolean)` -> retorna `false`.

## Notas

- APK firmado con **clave debug** (no instala sobre la original sin desinstalar; desinstalar la original borra datos de la app).
- Es el **base APK** parcheado (el XAPK original incluía splits de ABI/densidad).
- No se sube al repo el XAPK original ni artefactos intermedios de decompilación (`work/`).
- Análisis/patch estático: validar en dispositivo (inicio, reproducción, notificaciones, biblioteca).
