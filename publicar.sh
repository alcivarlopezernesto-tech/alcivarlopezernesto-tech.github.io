#!/usr/bin/env bash
# Publica el sitio de Cadenza Inc. en GitHub Pages, sin pasos manuales.
#
#   publicar.sh              commit de lo que haya + push + verificación
#   publicar.sh --solo-push  no toca el árbol, solo sube commits pendientes
#
# Verifica contra el sitio publicado que el teléfono sea el vigente y que el pie
# tenga YouTube, Instagram y Facebook, sin Telegram, X ni LinkedIn. Si no, avisa.
# Registro en ~/.local/state/cadenza_publicar.log.
set -uo pipefail

REPO="$HOME/MEGA/cadenza_inc/cadenza_site"
URL="https://alcivarlopezernesto-tech.github.io"
TEL_ESPERADO="096 193 5005"
LOG="$HOME/.local/state/cadenza_publicar.log"
mkdir -p "$(dirname "$LOG")"

log() { printf '%s %s\n' "$(date '+%F %T')" "$*" | tee -a "$LOG"; }
cd "$REPO" || { log "ERROR: no existe $REPO"; exit 1; }

if [[ "${1:-}" != "--solo-push" ]]; then
    if [[ -n "$(git status --porcelain)" ]]; then
        git add -A
        git -c user.name='Ernesto Alcívar' -c user.email='alcivarlopezernesto@gmail.com' \
            commit -q -m "Publicación $(date '+%F %H:%M')" || true
        log "commit hecho"
    fi
fi

git push espejo master >>"$LOG" 2>&1 && log "espejo actualizado" || log "aviso: espejo no actualizado"

if ! git push origin master:main >>"$LOG" 2>&1; then
    log "ERROR: no se pudo subir a GitHub. Revisa la clave SSH (~/.ssh/id_ed25519_github) o el token."
    tail -3 "$LOG" | sed 's/^/  /'
    exit 2
fi
log "push a GitHub OK"

for i in $(seq 1 18); do
    sleep 10
    HTML=$(curl -s -m 10 "$URL/contacto.html?cb=$RANDOM")
    TEL=$(grep -oE "096 [0-9]{3} [0-9]{4}" <<<"$HTML" | head -1)
    PIE=$(curl -s -m 10 "$URL/?cb=$RANDOM")
    if [[ "$TEL" == "$TEL_ESPERADO" ]] && grep -q 'aria-label="YouTube"' <<<"$PIE" \
        && grep -q 'aria-label="Instagram"' <<<"$PIE" \
        && grep -q 'aria-label="Facebook"' <<<"$PIE" \
        && ! grep -qE 'aria-label="(X|Telegram|LinkedIn)"' <<<"$PIE"; then
        log "PUBLICADO: teléfono y pie vigentes (YouTube, Instagram, Facebook; sin X, Telegram ni LinkedIn) — intento $i"
        exit 0
    fi
    MOTIVO=""
    [[ "$TEL" == "$TEL_ESPERADO" ]] || MOTIVO="teléfono en vivo: ${TEL:-sin dato}"
    if grep -qE 'aria-label="(X|Telegram|LinkedIn)"' <<<"$PIE"; then
        MOTIVO="$MOTIVO, pie todavía con redes retiradas"
    elif ! grep -q 'aria-label="YouTube"' <<<"$PIE"; then
        MOTIVO="$MOTIVO, pie sin iconos"
    fi
    log "esperando a Pages… intento $i (${MOTIVO})"
done

log "ERROR: el push subió pero Pages no refleja el teléfono y el pie nuevos en 3 minutos"
exit 3
