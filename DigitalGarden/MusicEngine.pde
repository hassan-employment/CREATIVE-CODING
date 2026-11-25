class MusicEngine {
  Minim minim;
  AudioPlayer player;
  int currentTrack = -1;
  int currentVideoId = -1;

  String[] files = {
    "music/Marshmello - FRIENDS.mp3",
    "music/Powfu - death bed.mp3",
    "music/Steve Lacy - Bad Habit.mp3",
    "music/Clairo - Bags.mp3",
    "music/Djo - End Of Beginning.mp3",
    "music/The 1975 - About You.mp3",
    "music/sombr - back to friends.mp3",
    "music/Arctic Monkeys - I Wanna Be Yours.mp3",
    "music/Jay-Z and Beyonce - 03 Bonnie and Clyde.mp3",
    "music/Boa - Duvet.mp3",
    "music/Empire Of The Sun - Walking On A Dream.mp3",
    "music/The Marias - No One Noticed.mp3",
    "music/WILLOW - Wait a Minute.mp3",
    "music/girl in red - we fell in love in october.mp3",
    "music/Mitski - My Love Mine All Mine.mp3",
    "music/Wallows - Are You Bored Yet.mp3",
    "music/Steve Lacy - Dark Red.mp3"
  };

  String[] names = {
    "FRIENDS by marshemllo",
    "death bed by beabadoobee",
    "Bad Habit by Steve Lacy",
    "Bags by Clairo",
    "End Of Beginning — Djo",
    "About You by The 1975",
    "back to friends by sombr",
    "I Wanna Be Yours by Arctic Monkeys",
    "'03 Bonnie Clyde by JayZ & Beyoncé",
    "Duvet by Bôa",
    "Walking On A Dream by Empire Of The Sun",
    "No One Noticed by The Marías",
    "Wait a Minute! by WILLOW",
    "we fell in love in october by girl in red",
    "My Love Mine All Mine by Mitski",
    "Are You Bored Yet? by Wallows, Clairo",
    "Dark Red by Steve Lacy"
  };

  MusicEngine() {
    minim = new Minim(DigitalGarden.this);
  }

  int trackFor(VideoData video) {
    return abs(video.id + video.group * 2) % files.length;
  }

  String trackName(VideoData video) {
    return names[trackFor(video)];
  }

  boolean isSelected(VideoData video) {
    return currentVideoId == video.id;
  }

  void play(VideoData video) {
    int wanted = trackFor(video);
    if (wanted == currentTrack && currentVideoId == video.id && player != null) {
      togglePause();
      return;
    }

    stopAndClose();
    currentTrack = wanted;
    currentVideoId = video.id;
    player = minim.loadFile(files[wanted], 2048);
    if (player == null) {
      currentTrack = -1;
      currentVideoId = -1;
      return;
    }
    player.play();
  }

  void togglePause() {
    if (player == null) return;
    if (player.isPlaying()) player.pause();
    else {
      if (player.position() >= player.length() - 100) player.rewind();
      player.play();
    }
  }

  void stop() {
    stopAndClose();
    currentTrack = -1;
    currentVideoId = -1;
  }

  void stopAndClose() {
    if (player != null) {
      player.pause();
      player.close();
      player = null;
    }
  }

  void close() {
    stopAndClose();
    if (minim != null) minim.stop();
  }
}
