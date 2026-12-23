#!/data/data/com.termux/files/usr/bin/bash
set -e
GHUSER=$(gh api user -q .login)
echo "akun: $GHUSER"
sed -i 's|applicationId = "com.lagradost.cloudstream3"|applicationId = "id.kamu.idflix"|' app/build.gradle.kts
sed -i 's|<string name="app_name">CloudStream</string>|<string name="app_name">IDFlix</string>|' app/src/main/res/values/strings.xml
F=app/src/main/java/com/lagradost/cloudstream3/ui/settings/GithubReleases.kt
sed -i "s|recloudstream/cloudstream|$GHUSER/idflix|g; s|\"recloudstream\"|\"$GHUSER\"|g" "$F"
git diff --stat
git add -A
git commit -m "identity: IDFlix app name, appId, updater"
git push
