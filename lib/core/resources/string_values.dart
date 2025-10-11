import 'package:music_app/core/resources/assets_values_manager.dart';
import 'package:music_app/core/resources/audio_manager.dart';
import 'package:music_app/model/recently_played_model.dart';
import '../../model/recommended_played_model.dart';

class Utils {
  Utils._();

  static const String titleOnBoardingPage = "Find Your Favourite";
  static const String music = "Music";
  static const stringSubTitleInbourdingPage =
      "Find Your Latest Favourite Music From Our Collection";
  static const String getStarted = "Get Started";
  static const String singMeToSleep = "sing me to sleep ";
  static const String recentlyPlayed = "Recently Played";
  static const String searchSong = "Search Song";
  static const String alanWalker = "alan walker";
  static const String sorry = "Sorry";
  static const String magentraRiddim = "Magenta Riddim";
  static const String upNext = "Up Next";
  static const String djSnake = "Dj Snake";
  static const String like = "Like";
  static const String queue = "Queue >";
  static const String playList = "playlist";
  static const String download = "download";
  static const String more = "more";
  static const String theWeekend = "The Weeknd";
  static const String justinBieber = "Justin Bieber";
  static const String pitBull = "PitBull";
  static const String friends = "Friends";
  static const String girlsLikeYou = "Girls like you";
  static const String maroon = "Maroon 5";
  static const String anneMarie = "Anne Marie";
  static const String newRules = "New rules";
  static const String dualLipa = "Dua Lipa";
  static const String recommendedMusic = "Recommended music";
  static const String nowPlaying = "Now Playing";
  static const String darkHorse  = "dark horse ft.juicy";
  static const String youBelongWithMe = "you belong with me";
  static const String alone = "Alone";
  static const String shapeOfYou = "shape of you";
  static const String katyPerry = "katy perry";
  static const String edsheeran = "Ed sheeran";
  static const String marshmello = "Marshmello";
  static const String giveMeEverything = "Give Me Everything";
  static const String taylorSwift = "Taylor Swift";
  static const String blindingLights = "Blinding Lights";

  //list
  static List<RecentlyPlayedModel> listRecentlyPlayed = [
    RecentlyPlayedModel(
      artistName: Utils.justinBieber,
      pathSong: AudioManager.sorrySong,
      image: AssetsValuesManager.justinBieber,
      songName: Utils.sorry,
    ),
    RecentlyPlayedModel(
      artistName: Utils.alanWalker,
      pathSong: AudioManager.singMeToSleepSong,
      image: AssetsValuesManager.alanWalker,
      songName: Utils.singMeToSleep,
    ),
    RecentlyPlayedModel(
      artistName: Utils.pitBull,
      pathSong: AudioManager.giveMeEverythingSong,
      image: AssetsValuesManager.pitbullSinger,
      songName: Utils.giveMeEverything,
    ),
    RecentlyPlayedModel(
      artistName: Utils.theWeekend,
      pathSong: AudioManager.blindingLights,
      image: AssetsValuesManager.weekendBlinding,
      songName: Utils.blindingLights,
    ),
  ];
  static List<ListRecommendedPlayedModel> recommendedPlayed = [
    ListRecommendedPlayedModel(
      image: AssetsValuesManager.djSnake,
      songName: Utils.magentraRiddim,
      artistName: Utils.djSnake,
    ),
    ListRecommendedPlayedModel(
      image: AssetsValuesManager.anneMarie,
      songName: Utils.friends,
      artistName: Utils.anneMarie,
    ),
    ListRecommendedPlayedModel(
      image: AssetsValuesManager.marshmello,
      songName: Utils.alone,
      artistName: Utils.marshmello,
    ),
    ListRecommendedPlayedModel(
      image: AssetsValuesManager.duaLipa,
      songName: Utils.newRules,
      artistName: Utils.dualLipa,
    ),
    ListRecommendedPlayedModel(
      image: AssetsValuesManager.taylorSwift,
      songName: Utils.youBelongWithMe,
      artistName: Utils.taylorSwift,
    ),
    ListRecommendedPlayedModel(
      image: AssetsValuesManager.edsheeran,
      songName: Utils.shapeOfYou,
      artistName: Utils.edsheeran,
    ),
    ListRecommendedPlayedModel(
      image: AssetsValuesManager.maroon,
      songName: Utils.girlsLikeYou,
      artistName: Utils.maroon,
    ),
    ListRecommendedPlayedModel(
      image: AssetsValuesManager.katyPerry,
      songName: Utils.darkHorse,
      artistName: Utils.katyPerry,
    ),
  ];
}

//! yiled *async
