#!/bin/sh
# Runs the TV script against a fake luna-send. On a PC: sh test/test.sh
cd "$(dirname "$0")" || exit 1
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
export T LOG="$T/log" PID="$T/pid"; PATH="$T:$PATH"
cat > "$T/luna-send" <<'F'
#!/bin/sh
echo "$5 $6" >> "$T/calls"
case "$5" in
  */getForegroundAppInfo) echo "{\"returnValue\":true,\"appId\":\"$(cat "$T/front")\"}" ;;
  */getPowerState) echo "{ \"state\": \"$(cat "$T/power")\", \"returnValue\": true }" ;;
  */running) printf '{"running":['; for a in $(cat "$T/running"); do printf '{"id":"%s","processid":"1"},' "$a"; done; echo '],"returnValue":true}' ;;
  */closeByAppId) id=$(echo "$6" | cut -d'"' -f4); sed -i "s/\b$id\b//" "$T/running" ;;
  */getPreloadPolicy) [ -f "$T/mute" ] || echo "{\"applications\":[{\"id\":\"netflix\",\"extPolicy\":[],\"isEnabled\":$(cat "$T/netflix"),\"preloadType\":\"periodic\"},{\"id\":\"amazon\",\"isEnabled\":true}]}" ;;
  */setPreloadPolicy) echo "$6" | sed 's/.*"isEnabled":\([a-z]*\).*/\1/' > "$T/netflix" ;;
esac
F
chmod +x "$T/luna-send"
ok() { if eval "$2"; then echo "ok   $1"; else echo "FAIL $1"; bad=1; fi; }
has() { grep -qw "$1" "$T/running"; }

sed -e 's/^KEEP=.*/KEEP="music airplay"/' -e 's/^PRELOAD=.*/PRELOAD="netflix:partial:periodic"/' ../tv/60-debloat-lg-tv > "$T/60-debloat-lg-tv"
set -- test; . "$T/60-debloat-lg-tv"

echo netflix game music airplay com.webos.app.home > "$T/running"; echo youtube > "$T/front"; echo Active > "$T/power"
close_background; ok 'first check closes nothing' 'has netflix && has game'
echo "Screen Saver" > "$T/power"; close_background; ok 'nothing closes under the screensaver' 'has netflix'
echo Active > "$T/power"; echo game > "$T/front"; forget_front; echo youtube > "$T/front"
close_background; ok 'closes what stayed in the background' '! has netflix'
ok 'an app you went back to gets more time' 'has game'
ok 'keeps -Keep and system apps' 'has music && has airplay && has com.webos.app.home'
echo game > "$T/front"; close_background; ok 'never closes the app in front' 'has game'

echo true > "$T/netflix"; set_preload false; ok 'preload off' '[ "$(cat "$T/netflix")" = false ]'
: > "$T/calls"; set_preload false; ok 'no write when nothing differs' '! grep -q setPreload "$T/calls"'
ok 'keeps mode and type' 'set_preload true; grep -q "\"preloadMode\":\"partial\",\"preloadType\":\"periodic\"" "$T/calls"'

echo false > "$T/netflix"; touch "$T/mute"
ok 'failed undo keeps the script' '! TICK=1 sh "$T/60-debloat-lg-tv" undo >/dev/null && [ -f "$T/60-debloat-lg-tv" ]'
rm "$T/mute"; sleep 1
ok 'undo restores and removes itself' 'sh "$T/60-debloat-lg-tv" undo | grep -q "UNDO OK" && [ "$(cat "$T/netflix")" = true ] && [ ! -f "$T/60-debloat-lg-tv" ]'
sed 's/^PRELOAD=.*/PRELOAD="netflix:partial:periodic"/' ../tv/60-debloat-lg-tv > "$T/60-debloat-lg-tv"; touch "$T/mute"
TICK=1 sh "$T/60-debloat-lg-tv" run & loop=$!; sleep 2; rm "$T/mute"; sleep 4
ok 'tries again soon when LG does not answer after a boot' '[ "$(cat "$T/netflix")" = false ]'
rm "$T/pid"; sleep 3
ok 'the loop ends when it is no longer the active copy' '! kill -0 $loop 2>/dev/null'
exit "${bad:-0}"
