{
  bibata-cursors,
  fetchurl,
  imagemagick,
  runCommand,
  xcursorgen,
}:

let
  cursorName = "Fairycore-Fairycat-Bibata";

  frame1 = fetchurl {
    url = "https://sweezy-cursors.com/wp-content/uploads/cursor/fairycore-aesthetic-fairycat-animated/fairycore-aesthetic-fairycat-animated-cursor-1.png";
    hash = "sha256-DXbhLSvyVvp0CHiydvUn1WK7XbB/8+6BuhS6GwSUPuU=";
  };

  frame2 = fetchurl {
    url = "https://sweezy-cursors.com/wp-content/uploads/cursor/fairycore-aesthetic-fairycat-animated/fairycore-aesthetic-fairycat-animated-cursor-2.png";
    hash = "sha256-b1UozyEEPp//ZAG8uHb5vAIxmG4x6T2oiOJnUVqMj1c=";
  };

  pointer = fetchurl {
    url = "https://sweezy-cursors.com/wp-content/uploads/cursor/fairycore-aesthetic-fairycat-animated/fairycore-aesthetic-fairycat-animated-pointer.png";
    hash = "sha256-DXbhLSvyVvp0CHiydvUn1WK7XbB/8+6BuhS6GwSUPuU=";
  };
in
runCommand "fairycore-fairycat-bibata-cursor-theme"
  {
    nativeBuildInputs = [
      imagemagick
      xcursorgen
    ];
    passthru.themeName = cursorName;
  }
  ''
    themeDir="$out/share/icons/${cursorName}"
    workDir="$TMPDIR/fairycat"
    mkdir -p "$themeDir/cursors" "$workDir"

    cursorConfig="$workDir/cursor.conf"
    pointerConfig="$workDir/pointer.conf"
    : > "$cursorConfig"
    : > "$pointerConfig"

    for size in 16 24 32 48 64 96 128; do
      case "$size" in
        16) xhot=0; yhot=2 ;;
        24) xhot=1; yhot=3 ;;
        32) xhot=1; yhot=4 ;;
        48) xhot=1; yhot=6 ;;
        64) xhot=2; yhot=8 ;;
        96) xhot=3; yhot=12 ;;
        128) xhot=4; yhot=16 ;;
      esac

      frame1Scaled="$workDir/cursor-1-$size.png"
      frame2Scaled="$workDir/cursor-2-$size.png"
      pointerScaled="$workDir/pointer-$size.png"

      magick ${frame1} -filter Lanczos -resize "''${size}x''${size}" "$frame1Scaled"
      magick ${frame2} -filter Lanczos -resize "''${size}x''${size}" "$frame2Scaled"
      magick ${pointer} -filter Lanczos -resize "''${size}x''${size}" "$pointerScaled"

      printf '%s %s %s %s 200\n' "$size" "$xhot" "$yhot" "$frame1Scaled" >> "$cursorConfig"
      printf '%s %s %s %s 200\n' "$size" "$xhot" "$yhot" "$frame2Scaled" >> "$cursorConfig"
      printf '%s %s %s %s\n' "$size" "$xhot" "$yhot" "$pointerScaled" >> "$pointerConfig"
    done

    xcursorgen "$cursorConfig" "$themeDir/cursors/left_ptr"
    xcursorgen "$pointerConfig" "$themeDir/cursors/hand2"

    for alias in arrow default top_left_arrow; do
      ln -s left_ptr "$themeDir/cursors/$alias"
    done

    for alias in \
      9d800788f1b08800ae810202380a0822 \
      e29285e634086352946a0e7090d73106 \
      pointer \
      pointing_hand; do
      ln -s hand2 "$themeDir/cursors/$alias"
    done

    cat > "$themeDir/index.theme" <<'EOF'
    [Icon Theme]
    Name=Fairycore Fairycat + Bibata
    Comment=Sweezy Fairycat normal and link cursors with Bibata Modern Ice fallback
    Inherits=Bibata-Modern-Ice
    EOF

    ln -s ${bibata-cursors}/share/icons/Bibata-Modern-Ice \
      "$out/share/icons/Bibata-Modern-Ice"
  ''
