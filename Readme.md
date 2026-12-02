Starship - Free and Open Source Forever - Made by Pixelated2026

Download the dmg file through releases or website.

If you get a warning, Use these instructions

1. ```hdiutil attach ~/Downloads/Starship.dmg```

2. ```mkdir -p ~/Applications```

3. ```cp -R "/Volumes/Starship Snowflake 2026.3/Starship Snowflake 2026.3.app" ~/Applications/```

4. ```xattr -dr com.apple.quarantine "~/Applications/Starship Snowflake 2026.3.app"```

5. ```codesign --force --deep --sign - "~/Applications/Starship Snowflake 2026.3.app"```

6. ```codesign --verify --deep --strict --verbose=2 "~/Applications/Starship Snowflake 2026.3.app"```

7. ```open "~/Applications/Starship Snowflake 2026.3.app"```

After doing this, You will be able to open the app using the apps ui or command+space and search starship or if they dont work, You can go in finder and open your user/applications/starship
