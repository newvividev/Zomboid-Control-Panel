set -eu
stage=/app/client/th-stage-final
live=/app/client/dist
test -s "$stage/index.html"
test -s "$stage/build-info.json"
test -s "$live/index.html"
node --input-type=module -e 'import { readFileSync } from "node:fs"; const [stage,live,sha]=process.argv.slice(1); const read=(dir,file)=>readFileSync(dir+"/"+file,"utf8").replace(/\r\n?/g,"\n"); const info=JSON.parse(readFileSync(stage+"/build-info.json","utf8")); const inline=(dir)=>read(dir,"index.html").match(/<script>([\s\S]*?)<\/script>/)?.[1]; if (info.buildSha!==sha || !inline(stage) || inline(stage)!==inline(live)) process.exit(1)' "$stage" "$live" 004bb97985ec16e2af8a2df430e5978d0f01ca81
cp -rn "$stage/assets/." "$live/assets/"
mv -f "$stage/index.html" "$live/index.html"
printf '%s\n' 'Thai frontend bundle activated.'
