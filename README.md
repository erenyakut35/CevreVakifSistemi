# 🌍 Çevre Vakfı Yönetim Sistemi (EcoFoundation System)

## 📌 Proje Özeti
Doğa Çevre Vakfı bünyesinde yürütülen gönüllü yönetimi, etkinlik organizasyonu ve bağış toplama süreçlerini dijitalleştirmek amacıyla geliştirilmiş, **Python ve MySQL** tabanlı modern bir masaüstü uygulamasıdır. Proje; yöneticiler ve gönüllüler için iki farklı yetki paneli sunarak operasyonel süreçleri hızlandırmayı ve verileri merkezi bir sistemde güvenle tutmayı hedefler.

## ⚙️ Temel Özellikler
* **👥 Çift Yönlü Kullanıcı Paneli:** * **Yönetici (Admin):** Üye yönetimi, yeni etkinlik oluşturma ve etkinlik bazlı (MVP bağışçı) detaylı finansal analizler.
  * **Gönüllü (Kullanıcı):** Bireysel katılım istatistikleri, etkinliklere kayıt olma ve sisteme entegre bağış yapabilme arayüzü.
* **🗄️ Gelişmiş Veritabanı Mimarisi:** 13 tablodan oluşan 3NF normalize edilmiş ilişkisel veritabanı (RDBMS). İş mantığı (Business Logic) ve raporlamalar performans amacıyla doğrudan **MySQL Stored Procedure**'leri (`sp_ortUstuMaaslar`, `sp_katilimciSayilari` vb.) ile veritabanı katmanında çözülmüştür.
* **🎨 Modern UI/UX Tasarımı:** Kullanıcı dostu, Dark/Light tema geçişlerini destekleyen `CustomTkinter` arayüzü.


## 🛠 Kullanılan Teknolojiler
* **Programlama Dili:** Python 3.x
* **Arayüz (GUI):** CustomTkinter, Tkinter (Treeview)
* **Veritabanı:** Native MySQL Server, MySQL Workbench
* **Veritabanı Sürücüsü:** `mysql-connector-python`

## 🚀 Kurulum ve Çalıştırma
Projeyi yerel bilgisayarınızda çalıştırmak için:

