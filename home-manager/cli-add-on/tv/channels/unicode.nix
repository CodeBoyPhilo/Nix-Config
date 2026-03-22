{ pkgs, ... }:
{
  metadata = {
    name = "unicode";
    description = "Search and insert unicode characters";
    requirements = [
      "awk"
      "perl"
    ];
  };
  source = {
    command = ''
      UNICODE_FILE="${pkgs.unicode-character-database}/share/unicode/UnicodeData.txt"
      awk -F';' '
        $2 !~ /^</ { print $1 "|" $2 }
      ' "$UNICODE_FILE" \
      | perl -CS -F'\|' -lane '
          $code = $F[0];
          $desc = $F[1];
          $char = chr(hex($code));
          print "U+$code|$char|$desc" if $char =~ /\p{Print}/;
      '
    '';
    shell = "bash";
    display = "{split:|:0}    {split:|:1}    {split:|:2}";
    output = "{split:|:1}";
  };
}
