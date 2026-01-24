# Task & Habit App

Bu proje, bir mülakat çalışması (**Interview Case**) olarak geliştirilmiş; **Clean Architecture** prensiplerine sadık kalan, **offline-first** (önce yerel veri) yaklaşımını benimseyen ve uzak sunucu senkronizasyonunu simüle eden bir Görev ve Alışkanlık takip uygulamasıdır.

---

## Güncelleme Notları

### v1.1.0 - Kalıcı Fake Server Desteği

Önceki sürümde fake server verileri sadece runtime'da bellekte tutuluyordu. Uygulama yeniden başlatıldığında eklenen görevler ve alışkanlıklar kayboluyordu.

**Yapılan İyileştirmeler:**

- **JSON Tabanlı Veri Saklama:** Fake server artık verileri `assets/` klasöründeki başlangıç JSON dosyalarından yükleyip, uygulama çalışırken cihazın `Documents` dizinine kalıcı olarak kaydediyor.
- **Gerçekçi API Simülasyonu:** Yeni eklenen, güncellenen veya silinen veriler JSON dosyasına yazılarak gerçek bir backend davranışı simüle ediliyor.
- **Sıralama İyileştirmesi:** Yeni eklenen görevler ve alışkanlıklar artık listelerin en üstünde görünüyor.

Bu güncelleme, Clean Architecture'ın esnekliğini göstererek Data Layer'da yapılan değişikliklerin UI katmanını etkilemediğini kanıtlamaktadır.

---

## Nasıl Çalıştırılır?

Projenin yerel ortamınızda sorunsuz çalışması için aşağıdaki adımları izleyebilirsiniz:

### 1. Bağımlılıkları Yükleyin
```bash
flutter pub get
```

### 2. Kod Üretimini Başlatın
```bash
build_runner build --delete-conflicting-outputs
```

### Uygulamayı Çalıştırın
```bash
flutter run --release
```

## Mimari Açıklama

Proje, Feature-First Clean Architecture (Özellik Odaklı Temiz Mimari) yapısı üzerine inşa edilmiştir. Klasör yapısı ve katmanlar şu şekildedir:

- Presentation Layer: UI bileşenleri ve Riverpod StateNotifier'ları içerir. İş mantığı (Business Logic) arayüzden tamamen ayrılmıştır.

- Domain Layer: Uygulamanın temel iş modellerini (TaskModel, HabitModel) ve varlıklarını tanımlar.

- Data Layer: Repository implementasyonlarını, yerel veri kaynaklarını (Hive) ve JSON dosyası tabanlı simüle edilmiş uzak sunucu (Fake Remote DataSource) mantığını barındırır. Fake server verileri `assets/` klasöründeki JSON dosyalarından yüklenir ve uygulama çalışırken `Documents` dizinine kaydedilir.

- Core: Uygulama genelinde paylaşılan sabitler (AppStrings, AppColors), temalar ve yönlendirme (GoRouter) yapılandırmasını içerir.

## State Management: Riverpod

Projede durum yönetimi çözümü olarak Riverpod tercih edilmiştir.

Neden Riverpod:

- Bağımsızlık: İş mantığının BuildContext'e ihtiyaç duymadan yönetilebilmesi.

- Güvenlik: Compile-time safe yapısı sayesinde hataların derleme aşamasında yakalanması.

- Async Yönetimi: Uzak sunucudan gelen verilerin yüklenme (loading) ve hata (error) durumlarını yerleşik olarak yönetebilmesi.

- Test Edilebilirlik: Provider'ların kolayca override edilebilmesi sayesinde birim test süreçlerini basitleştirmesi.

- ### Provider ve Bloc:

- Provider: BuildContext bağımlılığı nedeniyle logic katmanında kısıtlamalar yaratıyordu.

- BLoC: Bu ölçekteki bir görev uygulaması için aşırı kod kalabalığı (boilerplate) yaratacağı öngörülerek, daha hızlı ve yalın olan Riverpod seçilmiştir.

## Bilinen Eksikler ve Geliştirme Önerileri

- Çakışma Yönetimi: Senkronizasyon sırasında uzak sunucu verileri yerel verilerin üzerine yazılmaktadır. Gerçek bir senaryoda ID bazlı "Conflict Resolution" mantığı kurulmalıdır.

- Çoklu Dil Desteği: Şu an metinler AppStrings sınıfında toplanmıştır; ancak projenin büyümesi durumunda .arb dosyalarıyla flutter_localizations yapısına geçilebilir.

- Birim Testleri: Mimari test edililebilir kurgulanmıştır ancak tüm uç senaryolar için test kapsamı artırılabilir.

- Arka Plan Görevleri: Alışkanlık serilerinin otomatik kontrolü için arka planda çalışan servisler (Background Tasks) eklenebilir.

## APK Dosyası

app-release.apk adlı dosya kök dizinde yer almaktadır.

## Ekran Kaydı


<table style="width: 100%;">
<tr>
<td style="width: 50%; text-align: center;">
<img src="task.gif" width="300" alt="Light Mode Demo"/>

<b>Task Bölümü</b>

</td>
<td style="width: 50%; text-align: center;">
<img src="habit.gif" width="300" alt="Dark Mode Demo"/>

<b>Habit Bölümü</b>

</td>
</tr>
</table>