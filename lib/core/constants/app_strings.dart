class AppStrings {
  AppStrings._();
  // --- GENEL ---
  static const String appName = "Task & Habit";
  static const String appSlogan = "Görev ve Alışkanlık Takibi";
  static const String save = "Kaydet";
  static const String cancel = "İptal";
  static const String delete = "Sil";
  static const String edit = "Düzenle";
  static const String search = "Ara...";
  static const String error = "Bir hata oluştu";
  static const String loading = "Yükleniyor...";
  static const String retry = "Tekrar Dene";
  static const String day = "Gün";
  static const String searchHint = "Ara...";

  // --- GÖREVLER (TASKS) ---
  static const String tasksTitle = "Görevlerin";
  static const String newTask = "Yeni Görev";
  static const String editTask = "Görevi Düzenle";
  static const String createTask = "Görevi Oluştur";
  static const String saveChanges = "Değişiklikleri Kaydet";
  static const String taskTitleLabel = "Başlık *";
  static const String taskTitleLabelValidate = "Başlık Zorunludur";
  static const String taskDescLabel = "Açıklama";
  static const String taskPriorityLabel = "Öncelik";
  static const String taskDateLabel = "Bitiş Tarihi";
  static const String taskDateNotSelected = "Seçilmedi";
  static const String taskEmptyState = "Henüz görev eklemediniz";
  static const String taskDeleted = "Görev silindi";
  static const String taskServerError = "Sunucu hatası: Görevler yüklenemedi!";

  // --- ALIŞKANLIKLAR (HABITS) ---
  static const String habitsTitle = "Alışkanlıklar";
  static const String newHabit = "Yeni Alışkanlık";
  static const String editHabit = "Alışkanlığı Düzenle";
  static const String startHabit = "Alışkanlığı Başlat";
  static const String habitTitleLabel = "Alışkanlık Başlığı";
  static const String habitHint = "Örn: Kitap Oku, Su İç...";
  static const String habitTargetLabel = "Hedef Gün Sayısı";
  static const String habitEmptyState = "Henüz alışkanlık eklemediniz";
  static const String habitDeleted = "Alışkanlık silindi";
  static const String habitMotivation =
      "Bir davranışı alışkanlığa dönüştürmek için önerilen süre en az 21 gündür.";
  static const String habitCompletedToday = "Harika! Bugün tamamladın";
  static const String habitNotCompleted = "Bugün yapmayı unutma!";
  static const String habitServerError = "Sunucu hatası: Alışkanlıklar yüklenemedi!";

  // --- FILTRELER ---
  static const String filterAll = "Tümü";
  static const String filterActive = "Aktif";
  static const String filterCompleted = "Tamamlanan";
}
