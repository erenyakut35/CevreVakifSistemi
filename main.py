import customtkinter as ctk
from tkinter import ttk, messagebox
import tkinter as tk
import mysql.connector
from mysql.connector import Error
from datetime import datetime



RENK_KOYU_YESIL = "#1b5e20"
RENK_ACIK_YESIL = "#4caf50"
RENK_ARKA_PLAN = ("#f1f8e9", "#212121")  # Light ve Dark mod için ikili renk
RENK_KUTU_BG = ("white", "#3a3a3a")
RENK_ANA = "#2E7D32"
RENK_VURGU = "#66BB6A"
RENK_ALTIN = "#FFD700"

FONT_BUYUK = ("Roboto", 24, "bold")
FONT_NORMAL = ("Roboto", 16)
FONT_BUTON = ("Roboto", 18, "bold")

db_baglantisi = None
ana_pencere = None
giris_yapan_kullanici = None

ctk.set_appearance_mode("Light")
ctk.set_default_color_theme("green")


def db_baglan():
    """Veritabanı bağlantısını kontrol eder, yoksa yeni bağlantı açar."""
    global db_baglantisi
    try:
        # Bağlantı hiç kurulmamışsa veya zaman aşımına uğrayıp koptuysa yeniden bağlan
        if db_baglantisi is None or not db_baglantisi.is_connected():
            db_baglantisi = mysql.connector.connect(
                host="localhost",
                user="root",
                password="root",
                database="cevrevakifdb"
            )
        return True
    except Error as e:
        print(f"Veritabanı bağlantısında sıkıntı var: {e}")
        return False


def db_sorgu_calistir(sorgu, parametreler=None):
    """INSERT, UPDATE, DELETE gibi veri değiştiren işlemler için."""
    if not db_baglan(): return False
    try:
        cursor = db_baglantisi.cursor()
        if parametreler:
            # Parametreleri doğrudan stringe eklemek yerine böyle gönderiyoruz ki SQL Injection yemeyelim
            cursor.execute(sorgu, parametreler)
        else:
            cursor.execute(sorgu)

        db_baglantisi.commit()  # Değişiklikleri veritabanına işleme
        cursor.close()
        return True
    except Error as e:
        print(f"Sorgu patladı: {e}")
        return False


def db_veri_cek(sorgu, parametreler=None, tek_kayit=False):
    """SELECT işlemleri için veri çeker."""
    if not db_baglan(): return None
    try:
        # dictionary=True diyerek verileri ('Ad': 'Ahmet') şeklinde sözlük olarak alıyoruz, daha okunaklı oluyor.
        cursor = db_baglantisi.cursor(dictionary=True) if tek_kayit else db_baglantisi.cursor()

        if parametreler:
            cursor.execute(sorgu, parametreler)
        else:
            cursor.execute(sorgu)

        # Tek satır mı lazım yoksa liste mi?
        sonuc = cursor.fetchone() if tek_kayit else cursor.fetchall()
        cursor.close()
        return sonuc
    except Error as e:
        print(f"Veri çekerken hata: {e}")
        return None


def db_giris_kontrol(email, sifre, tablo):
    """Kullanıcı giriş bilgilerini doğrular."""
    # Tablo adına göre hangi kolona bakacağımızı seçiyoruz
    email_kolon = "yetkiliEmail" if tablo == "yetkililer" else "uyeEmail"
    sorgu = f"SELECT * FROM {tablo} WHERE {email_kolon} = %s AND kullaniciSifre = %s"
    return db_veri_cek(sorgu, (email, sifre), tek_kayit=True)


def cerceve_temizle(frame):
    """Bir frame içindeki eski widgetları temizler."""
    # Sayfa geçişlerinde üst üste binmesinler diye içini boşaltıyoruz
    for widget in frame.winfo_children():
        widget.destroy()


def global_tema_degistir():
    """Karanlık/Aydınlık mod arası geçiş yapar."""
    if ctk.get_appearance_mode() == "Dark":
        ctk.set_appearance_mode("Light")
    else:
        ctk.set_appearance_mode("Dark")


def tablo_olustur(parent, kolonlar):
    """Standart bir Treeview tablosu oluşturur, scrollbarları ile birlikte."""
    frame = ctk.CTkFrame(parent)
    # Satır ve sütun esnek olsun, pencere büyüyünce tablo da büyüsün
    frame.grid_rowconfigure(0, weight=1)
    frame.grid_columnconfigure(0, weight=1)

    tree = ttk.Treeview(frame, columns=kolonlar, show="headings")

    # Kaydırma çubuklarını (Scrollbar) ekleyip Treeview'e bağlıyoruz
    sb_y = ttk.Scrollbar(frame, orient="vertical", command=tree.yview)
    sb_x = ttk.Scrollbar(frame, orient="horizontal", command=tree.xview)
    tree.configure(yscrollcommand=sb_y.set, xscrollcommand=sb_x.set)

    tree.grid(row=0, column=0, sticky="nsew")
    sb_y.grid(row=0, column=1, sticky="ns")
    sb_x.grid(row=1, column=0, sticky="ew")

    # Tablo başlıkları ve satır stilleri
    style = ttk.Style()
    style.configure("Treeview", rowheight=30, font=("Arial", 12))
    style.configure("Treeview.Heading", font=("Arial", 13, "bold"))

    for col in kolonlar:
        tree.heading(col, text=col)
        tree.column(col, width=120, anchor="center")

    return frame, tree


#  YÖNETİCİ PANELİ
# Yöneticinin giriş yaptıktan sonra gördüğü tüm sayfalar


def admin_paneli_ac(kullanici_bilgisi):
    """YÖNETİCİ ANA EKRANI: Sol menüyü ve ana çerçeveyi kurar."""
    global giris_yapan_kullanici, ana_pencere
    giris_yapan_kullanici = kullanici_bilgisi

    # Ana pencereyi kapatmıyoruz, sadece gizliyoruz (withdraw). Çıkış yapınca geri getireceğiz.
    ana_pencere.withdraw()

    pencere = ctk.CTkToplevel()
    pencere.title(f"Yönetim Paneli - {giris_yapan_kullanici['yetkiliAd']}")
    pencere.geometry("1200x750")
    pencere.attributes('-topmost', True)  # Pencere hep en üstte kalsın

    def cikis_yap():
        pencere.destroy()
        # Gizlediğimiz ana pencereyi tekrar göster
        ana_pencere.deiconify()

    # Pencerenin 'X' butonuna basılınca çıkış fonksiyonunu çalıştır
    pencere.protocol("WM_DELETE_WINDOW", cikis_yap)

    pencere.columnconfigure(1, weight=1)
    pencere.rowconfigure(0, weight=1)

    # --- Sol Menü (Sidebar) ---
    sidebar = ctk.CTkFrame(pencere, width=230, corner_radius=0, fg_color=RENK_ANA)
    sidebar.grid(row=0, column=0, sticky="nsew")
    sidebar.rowconfigure(5, weight=1)

    ctk.CTkLabel(sidebar, text="YÖNETİM\nMERKEZİ", font=("Arial", 24, "bold"), text_color="white").grid(row=0, column=0,
                                                                                                        pady=40)

    # İçeriğin değişeceği ana alan
    icerik_frame = ctk.CTkFrame(pencere, corner_radius=0, fg_color="transparent")
    icerik_frame.grid(row=0, column=1, sticky="nsew", padx=20, pady=20)
    icerik_frame.columnconfigure(0, weight=1)
    icerik_frame.rowconfigure(1, weight=1)

    # Menü butonlarının fonksiyonları
    def git_uyeler():
        cerceve_temizle(icerik_frame)  # Önceki sayfayı temizle
        admin_sayfa_uyeler(icerik_frame)  # Yenisini yükle

    def git_etkinlikler():
        cerceve_temizle(icerik_frame)
        admin_sayfa_etkinlikler(icerik_frame)

    def git_finans():
        cerceve_temizle(icerik_frame)
        admin_sayfa_finans(icerik_frame)

    def buton_ekle(text, komut_fonksiyonu, row):
        ctk.CTkButton(sidebar, text=text, command=komut_fonksiyonu, fg_color="transparent", hover_color=RENK_KOYU_YESIL,
                      anchor="w", height=50).grid(row=row, column=0, padx=10, pady=5, sticky="ew")

    buton_ekle("👥 Üye Yönetimi", git_uyeler, 1)
    buton_ekle("📅 Etkinlik Yönetimi", git_etkinlikler, 2)
    buton_ekle("📊 Finans & Analiz", git_finans, 3)

    ctk.CTkButton(sidebar, text="🌙 / ☀️ Tema", command=global_tema_degistir, fg_color="#546E7A",
                  height=40).grid(row=6, column=0, padx=20, pady=10, sticky="ew")

    ctk.CTkButton(sidebar, text="Çıkış Yap", fg_color="#c62828",
                  command=cikis_yap).grid(row=7, column=0, pady=20, padx=20, sticky="ew")

    # İlk açılışta üye sayfasını getir
    admin_sayfa_uyeler(icerik_frame)


def admin_sayfa_uyeler(parent):
    """ADMIN - ÜYE YÖNETİMİ SAYFASI: Üyeleri listeleme, silme ve güncelleme işlemleri."""
    # Üst bar (Arama ve Başlık)
    ust_panel = ctk.CTkFrame(parent, fg_color="transparent")
    ust_panel.grid(row=0, column=0, sticky="ew", pady=(0, 10))
    ust_panel.columnconfigure(1, weight=1)  # Spacer column

    ctk.CTkLabel(ust_panel, text="Üye Listesi", font=FONT_BUYUK, text_color=RENK_KOYU_YESIL).grid(row=0, column=0,
                                                                                                  sticky="w")

    btn_frame = ctk.CTkFrame(ust_panel, fg_color="transparent")
    btn_frame.grid(row=0, column=2, sticky="e")

    ent_ara = ctk.CTkEntry(btn_frame, placeholder_text="Ara...", width=150)
    ent_ara.grid(row=0, column=0, padx=5)

    # Tabloyu oluşturuyoruz
    frm_tablo, tree = tablo_olustur(parent, ["ID", "Ad", "Soyad", "TC No", "E-Posta", "Telefon"])
    frm_tablo.grid(row=1, column=0, sticky="nsew")

    def listele():
        # Mevcut verileri temizle
        for i in tree.get_children(): tree.delete(i)

        aranan = ent_ara.get()
        sql = "SELECT uyeID, uyeAd, uyeSoyad, uyeTC, uyeEmail, uyeTel FROM uyeler"

        # Arama kutusu doluysa sorguya WHERE ekle
        if aranan: sql += f" WHERE uyeAd LIKE '%{aranan}%' OR uyeSoyad LIKE '%{aranan}%'"
        sql += " ORDER BY uyeID DESC"

        veriler = db_veri_cek(sql)
        if veriler:
            for veri in veriler: tree.insert("", "end", values=veri)

    def guncelle_popup_ac():
        secili = tree.selection()
        if not secili: messagebox.showwarning("Uyarı", "Lütfen güncellenecek üyeyi seçin."); return

        # Seçili satırın değerlerini al
        veri = tree.item(secili)['values']
        uye_id = veri[0]

        popup = ctk.CTkToplevel()
        popup.title("Üye Güncelle")
        popup.geometry("350x450")
        popup.attributes('-topmost', True)
        popup.columnconfigure(0, weight=1)

        ctk.CTkLabel(popup, text=f"ID: {uye_id} Düzenleniyor", font=FONT_BUTON).grid(row=0, column=0, pady=20)

        # Form alanlarını oluştur ve mevcut verileri içine doldur (insert)
        ent_ad = ctk.CTkEntry(popup, placeholder_text="Ad");
        ent_ad.grid(row=1, column=0, pady=5);
        ent_ad.insert(0, veri[1])
        ent_soyad = ctk.CTkEntry(popup, placeholder_text="Soyad");
        ent_soyad.grid(row=2, column=0, pady=5);
        ent_soyad.insert(0, veri[2])
        ent_tel = ctk.CTkEntry(popup, placeholder_text="Telefon");
        ent_tel.grid(row=3, column=0, pady=5);
        ent_tel.insert(0, str(veri[5]))
        ent_email = ctk.CTkEntry(popup, placeholder_text="Email");
        ent_email.grid(row=4, column=0, pady=5);
        ent_email.insert(0, veri[4])

        def kaydet():
            # Basit bir validasyon: Telefon harf içermesin
            if not ent_tel.get().isdigit(): messagebox.showwarning("Hata", "Telefon rakam olmalı!"); return

            sql = "UPDATE uyeler SET uyeAd=%s, uyeSoyad=%s, uyeTel=%s, uyeEmail=%s WHERE uyeID=%s"
            if db_sorgu_calistir(sql, (ent_ad.get(), ent_soyad.get(), ent_tel.get(), ent_email.get(), uye_id)):
                messagebox.showinfo("Başarılı", "Üye güncellendi.")
                listele()  # Tabloyu yenile
                popup.destroy()
            else:
                messagebox.showerror("Hata", "Güncelleme başarısız.")

        ctk.CTkButton(popup, text="KAYDET", command=kaydet, fg_color=RENK_KOYU_YESIL).grid(row=5, column=0, pady=20)

    def sil():
        secili = tree.selection()
        if not secili: return
        # Silmeden önce son bir kez soruyoruz
        if messagebox.askyesno("Dikkat", "Üye silinsin mi?", parent=parent.winfo_toplevel()):
            uye_id = tree.item(secili)['values'][0]
            db_sorgu_calistir("DELETE FROM uyeler WHERE uyeID = %s", (uye_id,))
            listele()

    # Butonlar
    ctk.CTkButton(btn_frame, text="🔍", width=40, command=listele).grid(row=0, column=1)
    ctk.CTkButton(btn_frame, text="✏️ Güncelle", fg_color="#F9A825", command=guncelle_popup_ac).grid(row=0, column=2,
                                                                                                     padx=5)
    ctk.CTkButton(btn_frame, text="🗑️ Sil", fg_color="#d32f2f", width=60, command=sil).grid(row=0, column=3, padx=5)
    ctk.CTkButton(btn_frame, text="🔄", width=40, command=listele).grid(row=0, column=4)

    listele()


def admin_sayfa_etkinlikler(parent):
    """ADMIN - ETKİNLİK YÖNETİMİ: Yeni etkinlik ekleme, tarih ayarları vb."""
    # Ekleme Formu
    frm_ekle = ctk.CTkFrame(parent, fg_color=RENK_KUTU_BG)
    frm_ekle.grid(row=0, column=0, sticky="ew", pady=10)

    ent_ad = ctk.CTkEntry(frm_ekle, placeholder_text="Etkinlik Adı", width=200);
    ent_ad.grid(row=0, column=0, padx=5, pady=10)
    ent_bas = ctk.CTkEntry(frm_ekle, placeholder_text="Bas (YYYY-AA-GG)", width=150);
    ent_bas.grid(row=0, column=1, padx=5)
    ent_bit = ctk.CTkEntry(frm_ekle, placeholder_text="Bit (YYYY-AA-GG)", width=150);
    ent_bit.grid(row=0, column=2, padx=5)

    frm_tablo, tree = tablo_olustur(parent, ["ID", "Etkinlik Adı", "Başlangıç", "Bitiş"])
    frm_tablo.grid(row=2, column=0, sticky="nsew")

    def listele():
        for i in tree.get_children(): tree.delete(i)
        veriler = db_veri_cek(
            "SELECT etkinlikID, etkinlikAdi, basTarih, bitTarih FROM etkinlikler ORDER BY basTarih DESC")
        if veriler:
            for veri in veriler: tree.insert("", "end", values=veri)

    def ekle():
        if not ent_ad.get():
            messagebox.showwarning("Hata", "Etkinlik adı giriniz.", parent=parent.winfo_toplevel());
            return

        try:
            # Tarih formatı doğru mu diye kontrol ediyoruz
            datetime.strptime(ent_bas.get(), '%Y-%m-%d')
            datetime.strptime(ent_bit.get(), '%Y-%m-%d')
        except:
            messagebox.showwarning("Tarih Hatası", "YYYY-AA-GG formatı gerekli.", parent=parent.winfo_toplevel());
            return

        if db_sorgu_calistir("INSERT INTO etkinlikler (etkinlikAdi, basTarih, bitTarih) VALUES (%s, %s, %s)",
                             (ent_ad.get(), ent_bas.get(), ent_bit.get())):
            listele();
            ent_ad.delete(0, tk.END)  # Başarılıysa ad kutusunu temizle
            messagebox.showinfo("Başarılı", "Etkinlik eklendi.", parent=parent.winfo_toplevel())
        else:
            messagebox.showerror("Hata", "Ekleme başarısız.", parent=parent.winfo_toplevel())

    def guncelle_popup_ac():
        secili = tree.selection()
        if not secili: messagebox.showwarning("Uyarı", "Etkinlik seçin."); return
        val = tree.item(secili)['values']
        etk_id = val[0]

        popup = ctk.CTkToplevel()
        popup.title("Etkinlik Güncelle")
        popup.geometry("350x400")
        popup.attributes('-topmost', True)
        popup.columnconfigure(0, weight=1)

        ctk.CTkLabel(popup, text=f"Etkinlik ID: {etk_id}", font=FONT_BUTON).grid(row=0, column=0, pady=20)
        e_ad = ctk.CTkEntry(popup);
        e_ad.grid(row=1, column=0, pady=5);
        e_ad.insert(0, val[1])
        e_bas = ctk.CTkEntry(popup);
        e_bas.grid(row=2, column=0, pady=5);
        e_bas.insert(0, val[2])
        e_bit = ctk.CTkEntry(popup);
        e_bit.grid(row=3, column=0, pady=5);
        e_bit.insert(0, val[3])

        def kaydet():
            try:
                datetime.strptime(e_bas.get(), '%Y-%m-%d')
                datetime.strptime(e_bit.get(), '%Y-%m-%d')
            except:
                messagebox.showwarning("Hata", "Tarih formatı bozuk");
                return

            if db_sorgu_calistir("UPDATE etkinlikler SET etkinlikAdi=%s, basTarih=%s, bitTarih=%s WHERE etkinlikID=%s",
                                 (e_ad.get(), e_bas.get(), e_bit.get(), etk_id)):
                messagebox.showinfo("Başarılı", "Güncellendi")
                listele();
                popup.destroy()

        ctk.CTkButton(popup, text="KAYDET", command=kaydet, fg_color=RENK_KOYU_YESIL).grid(row=4, column=0, pady=20)

    def sil():
        secili = tree.selection()
        if not secili: return
        if messagebox.askyesno("Sil", "Etkinlik silinsin mi?", parent=parent.winfo_toplevel()):
            db_sorgu_calistir("DELETE FROM etkinlikler WHERE etkinlikID=%s", (tree.item(secili)['values'][0],))
            listele()

    ctk.CTkButton(frm_ekle, text="+ EKLE", fg_color=RENK_ACIK_YESIL, command=ekle).grid(row=0, column=3, padx=10)

    frm_btn = ctk.CTkFrame(parent, fg_color="transparent")
    frm_btn.grid(row=1, column=0, sticky="ew")
    frm_btn.columnconfigure(0, weight=1)

    ctk.CTkButton(frm_btn, text="🗑️ Sil", fg_color="#d32f2f", width=60, command=sil).grid(row=0, column=1, padx=5)
    ctk.CTkButton(frm_btn, text="✏️ Güncelle", fg_color="#F9A825", width=90, command=guncelle_popup_ac).grid(row=0,
                                                                                                             column=2,
                                                                                                             padx=5)

    listele()


def admin_sayfa_finans(parent):
    """ADMIN - FİNANS SAYFASI: En çok bağış yapan kişi (MVP) ve etkinlik bazlı bağış analizi."""
    # En üstteki kart: En çok bağış yapan kişi
    frm_mvp = ctk.CTkFrame(parent, fg_color=("#FFF8E1", "#423d2b"), border_color=RENK_ALTIN, border_width=3)
    frm_mvp.grid(row=0, column=0, sticky="ew", pady=(0, 20))
    frm_mvp.columnconfigure(0, weight=1)

    # Karmaşık bir sorgu: Bağışları toplayıp (SUM), üyeye göre gruplayıp (GROUP BY), en yükseği (ORDER BY DESC) alıyoruz.
    mvp_veri = db_veri_cek(
        "SELECT u.uyeAd, u.uyeSoyad, SUM(b.bagisMiktari) as top FROM bagislar b JOIN uyeler u ON b.uyeID = u.uyeID GROUP BY u.uyeID ORDER BY top DESC LIMIT 1",
        tek_kayit=True)
    mvp_yazi = f"{mvp_veri['uyeAd']} {mvp_veri['uyeSoyad']} ({int(mvp_veri['top'])} TL)" if mvp_veri else "Veri Yok"

    ctk.CTkLabel(frm_mvp, text="👑 TÜM ZAMANLARIN EN ÇOK BAĞIŞ YAPANI 👑", font=("Arial", 16, "bold"),
                 text_color="#FF8F00").grid(row=0, column=0, pady=5)
    ctk.CTkLabel(frm_mvp, text=mvp_yazi, font=("Arial", 28, "bold"), text_color=RENK_KOYU_YESIL).grid(row=1, column=0,
                                                                                                      pady=(0, 10))

    # Alt kısım ikiye bölünecek: Solda etkinlik listesi, sağda detaylar
    alt_panel = ctk.CTkFrame(parent, fg_color="transparent")
    alt_panel.grid(row=1, column=0, sticky="nsew")
    alt_panel.columnconfigure(0, weight=1)
    alt_panel.columnconfigure(1, weight=1)
    parent.rowconfigure(1, weight=1)

    # --- SOL TARAF (Liste) ---
    frm_sol = ctk.CTkFrame(alt_panel)
    frm_sol.grid(row=0, column=0, sticky="nsew", padx=(0, 10))
    frm_sol.columnconfigure(0, weight=1)
    frm_sol.rowconfigure(1, weight=1)
    ctk.CTkLabel(frm_sol, text="Analiz İçin Etkinlik Seçin:", font=FONT_BUTON).grid(row=0, column=0, pady=10)

    tree = ttk.Treeview(frm_sol, columns=["ID", "Etkinlik Adı"], show="headings")
    tree.heading("ID", text="ID");
    tree.column("ID", width=40)
    tree.heading("Etkinlik Adı", text="Etkinlik Adı")
    tree.grid(row=1, column=0, sticky="nsew", padx=5, pady=5)

    veriler = db_veri_cek("SELECT etkinlikID, etkinlikAdi FROM etkinlikler ORDER BY basTarih DESC")
    if veriler:
        for v in veriler: tree.insert("", "end", values=v)

    # --- SAĞ TARAF (Detaylar) ---
    frm_sag = ctk.CTkFrame(alt_panel, fg_color=("white", "#3a3a3a"))
    frm_sag.grid(row=0, column=1, sticky="nsew")
    frm_sag.columnconfigure(0, weight=1)

    lbl_info = ctk.CTkLabel(frm_sag, text="👈 Soldan seçim yapın", font=("Arial", 18, "bold"), text_color="gray")
    lbl_info.grid(row=0, column=0, pady=50)

    # Listeden bir şeye tıklayınca çalışacak fonksiyon
    def analiz_getir(event):
        secili = tree.selection()
        if not secili: return

        # Sağ tarafı temizle
        for w in frm_sag.winfo_children(): w.destroy()

        item = tree.item(secili)
        etk_id = item['values'][0]
        etk_ad = item['values'][1]

        ctk.CTkLabel(frm_sag, text=etk_ad, font=FONT_BUYUK, text_color=RENK_KOYU_YESIL).grid(row=0, column=0, pady=20)

        # 1. Bu etkinlik için toplanan toplam para
        res_toplam = db_veri_cek(
            f"SELECT SUM(b.bagisMiktari) FROM bagislar b JOIN katilim k ON b.uyeID = k.uyeID WHERE k.etkinlikID = {etk_id}",
            tek_kayit=True)
        toplam = int(res_toplam.get(list(res_toplam.keys())[0]) or 0) if res_toplam else 0

        # 2. Bu etkinliğe katılanlar arasında en çok bağış yapan (MVP)
        res_mvp = db_veri_cek(
            f"SELECT u.uyeAd, u.uyeSoyad, SUM(b.bagisMiktari) as top FROM bagislar b JOIN uyeler u ON b.uyeID = u.uyeID JOIN katilim k ON u.uyeID = k.uyeID WHERE k.etkinlikID = {etk_id} GROUP BY u.uyeID ORDER BY top DESC LIMIT 1",
            tek_kayit=True)
        mvp_text = f"{res_mvp['uyeAd']} {res_mvp['uyeSoyad']} ({int(res_mvp['top'])} TL)" if res_mvp else "Veri Yok"

        # İstatistikleri göstermek için küçük kartlar oluşturan yardımcı fonksiyon
        def kart(baslik, deger, ikon, r):
            f = ctk.CTkFrame(frm_sag, fg_color=RENK_ARKA_PLAN, corner_radius=10)
            f.grid(row=r, column=0, sticky="ew", padx=20, pady=10)
            f.columnconfigure(1, weight=1)
            ctk.CTkLabel(f, text=ikon, font=("Arial", 30)).grid(row=0, column=0, rowspan=2, padx=20, pady=10)
            ctk.CTkLabel(f, text=baslik, font=("Arial", 12, "bold"), text_color="gray").grid(row=0, column=1,
                                                                                             sticky="w", pady=(10, 0))
            ctk.CTkLabel(f, text=deger, font=("Arial", 18, "bold"), text_color=RENK_KOYU_YESIL).grid(row=1, column=1,
                                                                                                     sticky="w",
                                                                                                     pady=(0, 10))

        kart("Katılımcıların Toplam Bağışı", f"{toplam} TL", "💰", 1)
        kart("Bu Etkinliğin En Değerli Bağışçısı", mvp_text, "🏆", 2)

    # <<TreeviewSelect>> olayı, listede seçim değiştiğinde tetiklenir
    tree.bind("<<TreeviewSelect>>", analiz_getir)


#  KULLANIC PANELİ
# Normal üyelerin (Gönüllülerin) giriş yaptıktan sonra gördüğü profil ve işlemler.


def kullanici_paneli_ac(kullanici_bilgisi):
    """KULLANICI ANA EKRANI: Gönüllü profil sayfası ve menüsü."""
    global giris_yapan_kullanici, ana_pencere
    giris_yapan_kullanici = kullanici_bilgisi
    ana_pencere.withdraw()

    pencere = ctk.CTkToplevel()
    pencere.title(f"Gönüllü Paneli - {giris_yapan_kullanici['uyeAd']}")
    pencere.geometry("1100x700")
    pencere.attributes('-topmost', True)

    def cikis_yap():
        pencere.destroy()
        ana_pencere.deiconify()

    pencere.protocol("WM_DELETE_WINDOW", cikis_yap)

    pencere.columnconfigure(1, weight=1)
    pencere.rowconfigure(0, weight=1)

    sidebar = ctk.CTkFrame(pencere, width=250, corner_radius=0, fg_color=RENK_ANA)
    sidebar.grid(row=0, column=0, sticky="nsew")
    sidebar.rowconfigure(5, weight=1)
    sidebar.columnconfigure(0, weight=1)  # Center content in sidebar

    ctk.CTkLabel(sidebar, text="🌱", font=("Arial", 60)).grid(row=0, column=0, pady=40)
    ctk.CTkLabel(sidebar, text=f"{giris_yapan_kullanici['uyeAd']}\n{giris_yapan_kullanici['uyeSoyad']}",
                 font=("Roboto", 20, "bold"), text_color="white").grid(row=1, column=0)

    icerik_frame = ctk.CTkFrame(pencere, corner_radius=20, fg_color=RENK_KUTU_BG)
    icerik_frame.grid(row=0, column=1, sticky="nsew", padx=20, pady=20)
    icerik_frame.columnconfigure(0, weight=1)
    icerik_frame.rowconfigure(0, weight=1)

    def git_ozet():
        cerceve_temizle(icerik_frame)
        kullanici_sayfa_ozet(icerik_frame)

    def git_etkinlik():
        cerceve_temizle(icerik_frame)
        kullanici_sayfa_etkinlik(icerik_frame)

    def git_gecmis():
        cerceve_temizle(icerik_frame)
        kullanici_sayfa_gecmis(icerik_frame)

    def buton_ekle(txt, cmd_fonksiyonu, r):
        ctk.CTkButton(sidebar, text=txt, command=cmd_fonksiyonu, fg_color="transparent", hover_color=RENK_VURGU,
                      height=50).grid(
            row=r, column=0, sticky="ew", padx=10)

    buton_ekle("🏠 Özet", git_ozet, 2)
    buton_ekle("📅 Etkinlikler", git_etkinlik, 3)
    buton_ekle("✅ Geçmiş", git_gecmis, 4)

    ctk.CTkButton(sidebar, text="🌙 / ☀️ Tema", command=global_tema_degistir, fg_color="#546E7A",
                  height=40).grid(row=6, column=0, padx=20, pady=10, sticky="ew")

    ctk.CTkButton(sidebar, text="Çıkış", fg_color="#D32F2F", command=cikis_yap).grid(row=7, column=0, pady=20, padx=20,
                                                                                     sticky="ew")

    kullanici_sayfa_ozet(icerik_frame)


def kullanici_sayfa_ozet(parent):
    """KULLANICI - ÖZET SAYFASI: Hoşgeldin mesajı ve toplam bağış/etkinlik sayısı."""
    parent.rowconfigure(2, weight=0)
    ctk.CTkLabel(parent, text=f"Tekrar Hoşgeldin, {giris_yapan_kullanici['uyeAd']}! 🌿", font=FONT_BUYUK,
                 text_color=RENK_ANA).grid(row=0, column=0, pady=40)

    stats_frame = ctk.CTkFrame(parent, fg_color="transparent")
    stats_frame.grid(row=1, column=0)

    # Kullanıcının istatistiklerini çekme
    res_katilim = db_veri_cek(f"SELECT COUNT(*) FROM katilim WHERE uyeID={giris_yapan_kullanici['uyeID']}",
                              tek_kayit=True)
    sayi = res_katilim.get(list(res_katilim.keys())[0]) if res_katilim else 0

    res_bagis = db_veri_cek(f"SELECT SUM(bagisMiktari) FROM bagislar WHERE uyeID={giris_yapan_kullanici['uyeID']}",
                            tek_kayit=True)
    toplam = int(res_bagis.get(list(res_bagis.keys())[0]) or 0) if res_bagis else 0

    def kart_yap(baslik, deger, ikon, col):
        f = ctk.CTkFrame(stats_frame, border_color=RENK_VURGU, border_width=2, width=250, height=150)
        f.grid(row=0, column=col, padx=20)
        # grid_propagate(False) yapmazsak frame içeriğe göre küçülür, boyut bozulur
        f.grid_propagate(False)
        f.columnconfigure(0, weight=1)
        ctk.CTkLabel(f, text=ikon, font=("Arial", 40)).grid(row=0, column=0, pady=10)
        ctk.CTkLabel(f, text=str(deger), font=FONT_BUYUK, text_color=RENK_ANA).grid(row=1, column=0)
        ctk.CTkLabel(f, text=baslik).grid(row=2, column=0)

    kart_yap("Katıldığın Etkinlik", sayi, "🎪", 0)
    kart_yap("Toplam Bağış (TL)", toplam, "💖", 1)


def kullanici_sayfa_etkinlik(parent):
    """KULLANICI - ETKİNLİKLER: Etkinliklere katılma ve bağış yapma ekranı."""
    parent.columnconfigure(0, weight=1)
    parent.columnconfigure(1, weight=1)

    frm_sol = ctk.CTkFrame(parent, fg_color="transparent")
    frm_sol.grid(row=0, column=0, sticky="nsew", padx=10)
    frm_sol.columnconfigure(0, weight=1)
    frm_sol.rowconfigure(1, weight=1)

    ctk.CTkLabel(frm_sol, text="Etkinlik Listesi", font=FONT_BUTON).grid(row=0, column=0, pady=10)
    tree = ttk.Treeview(frm_sol, columns=["ID", "Ad", "Tarih"], show="headings")
    tree.heading("ID", text="ID");
    tree.column("ID", width=30)
    tree.heading("Ad", text="Etkinlik");
    tree.column("Ad", width=150)
    tree.heading("Tarih", text="Tarih");
    tree.column("Tarih", width=80)
    tree.grid(row=1, column=0, sticky="nsew")

    veriler = db_veri_cek("SELECT etkinlikID, etkinlikAdi, basTarih FROM etkinlikler ORDER BY basTarih DESC")
    if veriler:
        for v in veriler: tree.insert("", "end", values=v)

    frm_sag = ctk.CTkFrame(parent)
    frm_sag.grid(row=0, column=1, sticky="nsew", padx=10)
    frm_sag.columnconfigure(0, weight=1)

    lbl_secilen = ctk.CTkLabel(frm_sag, text="👈 Etkinlik Seçin", font=FONT_NORMAL)
    lbl_secilen.grid(row=0, column=0, pady=20)

    ent_miktar = ctk.CTkEntry(frm_sag, placeholder_text="Bağış Tutarı (TL)")
    ent_miktar.grid(row=1, column=0, pady=5)
    ent_kart = ctk.CTkEntry(frm_sag, placeholder_text="Kart No (16 Hane)")
    ent_kart.grid(row=2, column=0, pady=5)

    def secim_yapildi(event):
        secili = tree.selection()
        if secili:
            item = tree.item(secili)
            lbl_secilen.configure(text=f"Seçilen: {item['values'][1]}\n(ID: {item['values'][0]})")

    tree.bind("<<TreeviewSelect>>", secim_yapildi)

    def bagis_yap():
        secili = tree.selection()
        if not secili: messagebox.showwarning("Hata", "Etkinlik seçmediniz."); return
        miktar = ent_miktar.get()
        kart = ent_kart.get().replace(" ", "")

        if not miktar.isdigit(): messagebox.showwarning("Hata", "Geçersiz Tutar"); return
        if len(kart) != 16 or not kart.isdigit(): messagebox.showwarning("Hata", "Kart No 16 hane olmalı!"); return

        if db_sorgu_calistir("INSERT INTO bagislar (uyeID, bagisMiktari, bagisTarihi) VALUES (%s, %s, CURDATE())",
                             (giris_yapan_kullanici['uyeID'], int(miktar))):
            messagebox.showinfo("Başarılı", "Bağışınız alındı!")
            ent_miktar.delete(0, tk.END)
            ent_kart.delete(0, tk.END)

    def katil():
        secili = tree.selection()
        if not secili: messagebox.showwarning("Hata", "Etkinlik seçmediniz."); return
        etk_id = tree.item(secili)['values'][0]

        # Mükerrer kayıt kontrolü (Aynı kişi aynı etkinliğe iki kere katılamasın)
        kontrol = db_veri_cek(
            f"SELECT * FROM katilim WHERE uyeID={giris_yapan_kullanici['uyeID']} AND etkinlikID={etk_id}",
            tek_kayit=True)
        if kontrol:
            messagebox.showinfo("Bilgi", "Zaten kayıtlısınız.")
        else:
            if db_sorgu_calistir("INSERT INTO katilim (uyeID, etkinlikID) VALUES (%s, %s)",
                                 (giris_yapan_kullanici['uyeID'], etk_id)):
                messagebox.showinfo("Başarılı", "Kayıt oldunuz!")

    ctk.CTkButton(frm_sag, text="BAĞIŞ YAP", fg_color="#F9A825", command=bagis_yap).grid(row=3, column=0, pady=20)
    ctk.CTkButton(frm_sag, text="KATIL", fg_color=RENK_ANA, command=katil).grid(row=4, column=0, pady=5)


def kullanici_sayfa_gecmis(parent):
    """KULLANICI - GEÇMİŞ: Kullanıcının daha önce katıldığı etkinlikler listesi."""
    # Basit bir listeleme sayfası
    tree = ttk.Treeview(parent, columns=["Etkinlik", "Tarih"], show="headings")
    tree.heading("Etkinlik", text="Etkinlik")
    tree.heading("Tarih", text="Tarih")
    tree.grid(row=0, column=0, sticky="nsew", padx=20, pady=20)

    # JOIN kullanarak farklı tablolardaki (Etkinlik ve Katılım) verileri birleştiriyoruz
    veriler = db_veri_cek(f"""SELECT e.etkinlikAdi, e.basTarih FROM etkinlikler e 
                              JOIN katilim k ON e.etkinlikID = k.etkinlikID 
                              WHERE k.uyeID = {giris_yapan_kullanici['uyeID']}""")
    if veriler:
        for v in veriler: tree.insert("", "end", values=v)


# GİRİŞ VE KAYIT EKRANLARI
# Kullanıcıların sisteme girmesini veya yeni üye olmasını sağlayan pencereler.


def pencere_uye_giris_ac():
    """ÜYE GİRİŞ EKRANI: Email ve şifre sorar."""
    top = ctk.CTkToplevel()
    top.title("Üye Girişi");
    top.geometry("300x350")
    top.attributes('-topmost', True)
    top.columnconfigure(0, weight=1)

    ctk.CTkLabel(top, text="Üye Girişi", font=FONT_BUYUK, text_color=RENK_KOYU_YESIL).grid(row=0, column=0, pady=20)
    ent_mail = ctk.CTkEntry(top, placeholder_text="E-Posta");
    ent_mail.grid(row=1, column=0, pady=5)
    ent_pass = ctk.CTkEntry(top, placeholder_text="Şifre", show="*");
    ent_pass.grid(row=2, column=0, pady=5)  # Şifre yıldızlı görünsün

    def giris():
        user = db_giris_kontrol(ent_mail.get(), ent_pass.get(), "uyeler")
        if user:
            top.destroy()
            kullanici_paneli_ac(user)
        else:
            messagebox.showerror("Hata", "Bilgiler Yanlış")

    ctk.CTkButton(top, text="Giriş", command=giris, fg_color=RENK_KOYU_YESIL).grid(row=3, column=0, pady=20)


def pencere_admin_giris_ac():
    """ADMİN GİRİŞ EKRANI: Sadece yetkililer girebilir."""
    top = ctk.CTkToplevel()
    top.title("Yönetici Girişi");
    top.geometry("300x350")
    top.attributes('-topmost', True)
    top.columnconfigure(0, weight=1)

    ctk.CTkLabel(top, text="Yönetici", font=FONT_BUYUK, text_color="gray").grid(row=0, column=0, pady=20)
    ent_mail = ctk.CTkEntry(top, placeholder_text="Admin E-Posta");
    ent_mail.grid(row=1, column=0, pady=5)
    ent_pass = ctk.CTkEntry(top, placeholder_text="Şifre", show="*");
    ent_pass.grid(row=2, column=0, pady=5)

    def giris():
        admin = db_giris_kontrol(ent_mail.get(), ent_pass.get(), "yetkililer")
        if admin:
            top.destroy()
            admin_paneli_ac(admin)
        else:
            messagebox.showerror("Hata", "Yetkisiz")

    ctk.CTkButton(top, text="Yönetici Girişi", command=giris, fg_color="gray").grid(row=3, column=0, pady=20)


def pencere_kayit_ac():
    """KAYIT OLMA EKRANI: Yeni üye formunu doldurup DB'ye kaydeder."""
    top = ctk.CTkToplevel()
    top.title("Kayıt Ol");
    top.geometry("400x650")
    top.attributes('-topmost', True)
    top.columnconfigure(0, weight=1)

    alanlar = {}
    etiketler = [("Ad", "Ad"), ("Soyad", "Soyad"), ("TC", "TC No"), ("Tel", "Telefon"),
                 ("Email", "E-Posta"), ("Sifre", "Şifre"), ("Dogum", "Doğum (YYYY-AA-GG)")]

    row_val = 0
    # For döngüsü ile entryleri hızlıca oluşturma
    for key, label in etiketler:
        ctk.CTkLabel(top, text=label).grid(row=row_val, column=0)
        row_val += 1
        e = ctk.CTkEntry(top, width=250)
        if key == "Sifre": e.configure(show="*")
        e.grid(row=row_val, column=0, pady=2)
        row_val += 1
        alanlar[key] = e

    def kaydet():
        val = {k: v.get() for k, v in alanlar.items()}

        # Basit validasyonlar
        if not all(val.values()): messagebox.showwarning("Eksik", "Boş alan bırakmayın."); return
        if len(val["TC"]) != 11 or not val["TC"].isdigit(): messagebox.showwarning("Hata", "Geçersiz TC"); return
        try:
            datetime.strptime(val["Dogum"], '%Y-%m-%d')
        except:
            messagebox.showwarning("Hata", "Tarih YYYY-AA-GG olmalı");
            return

        sql = """INSERT INTO uyeler (uyeAd, uyeSoyad, uyeTC, uyeEmail, kullaniciSifre, uyeTel, uyeDogumTarih, uyelikTarihi) 
                 VALUES (%s, %s, %s, %s, %s, %s, %s, CURDATE())"""
        basari = db_sorgu_calistir(sql, (val["Ad"], val["Soyad"], val["TC"], val["Email"], val["Sifre"], val["Tel"],
                                         val["Dogum"]))

        if basari:
            messagebox.showinfo("Başarılı", "Kayıt tamam!")
            top.destroy()
        else:
            messagebox.showerror("Hata", "Kayıt yapılamadı (Email/TC çakışması).")

    ctk.CTkButton(top, text="Kayıt Ol", command=kaydet, fg_color=RENK_ACIK_YESIL).grid(row=row_val, column=0, pady=20)


#  ANA EKRAN
# Program çalıştırıldığında ilk açılan pencere


def ana_ekrani_kur():
    global ana_pencere
    ana_pencere = ctk.CTk()
    ana_pencere.title("Doğa Çevre Vakfı")
    ana_pencere.geometry("500x700")
    ana_pencere.configure(fg_color=RENK_ARKA_PLAN)

    ana_pencere.columnconfigure(0, weight=1)
    ana_pencere.rowconfigure(1, weight=1)

    frm_ust = ctk.CTkFrame(ana_pencere, fg_color="transparent")
    frm_ust.grid(row=0, column=0, pady=50)
    frm_ust.columnconfigure(0, weight=1)

    ctk.CTkLabel(frm_ust, text="🌱", font=("Arial", 60)).grid(row=0, column=0)
    ctk.CTkLabel(frm_ust, text="ÇEVRE VAKFI", font=("Helvetica", 30, "bold"), text_color=RENK_KOYU_YESIL).grid(row=1,
                                                                                                               column=0)

    # Tema butonu (Sağ üst köşe)
    btn_tema = ctk.CTkButton(ana_pencere, text="🌙 / ☀️", width=60, command=global_tema_degistir, fg_color="gray")
    btn_tema.place(relx=0.95, rely=0.05, anchor="ne")

    frm_btn = ctk.CTkFrame(ana_pencere, fg_color=RENK_KUTU_BG, corner_radius=20)
    frm_btn.grid(row=1, column=0, sticky="ew", padx=40, pady=20)
    frm_btn.columnconfigure(0, weight=1)

    ctk.CTkButton(frm_btn, text="ÜYE GİRİŞİ", height=50, fg_color=RENK_KOYU_YESIL, font=FONT_BUTON,
                  command=pencere_uye_giris_ac).grid(row=0, column=0, padx=40, pady=20, sticky="ew")

    ctk.CTkButton(frm_btn, text="KAYIT OL", height=50, fg_color="transparent", border_width=2,
                  border_color=RENK_KOYU_YESIL, text_color=RENK_KOYU_YESIL, font=FONT_BUTON,
                  command=pencere_kayit_ac).grid(row=1, column=0, padx=40, pady=20, sticky="ew")

    ctk.CTkButton(ana_pencere, text="Yönetici Girişi", fg_color="transparent", text_color="gray",
                  command=pencere_admin_giris_ac).grid(row=2, column=0, pady=20)

    ana_pencere.mainloop()


ana_ekrani_kur()