class RecentlyPlayedModel {
  final String image;
  final String songName;
  final String artistName;
  final String pathSong;

  const RecentlyPlayedModel({
    required this.artistName,
    required this.pathSong,
    required this.image,
    required this.songName,
  });
}
