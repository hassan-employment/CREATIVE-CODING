class VideoData {
  int id, group;
  String title, category;
  long views, likes, comments;
  float seconds;
  VideoData(TableRow row) {
    id = row.getInt("id");
    title = row.getString("title");
    if (title == null || title.trim().length() == 0) title = "Untitled video";
    category = row.getString("category");
    if (category == null || category.trim().length() == 0) category = "Other";
    group = categoryGroup(category);
    views = readCount(row, "views");
    likes = readCount(row, "likes");
    comments = readCount(row, "comments");
    seconds = row.getFloat("seconds");
  }


  String count(long n) {
    return n < 0 ? "Unavailable" : String.format(java.util.Locale.UK, "%,d", n);
  }
}
