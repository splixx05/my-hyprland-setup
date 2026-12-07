function :yt() {

  read -p "URL? " $url
 
  # pls define your own dir for storage
  yt-dlp -x --audio-format mp3 \
    --embed-metadata \
    --embed-thumbnail \
    --output "$HOME/myStuff/Music/yt/%(uploader)s - %(title)s.%(ext)s" \
    "$url"
}
