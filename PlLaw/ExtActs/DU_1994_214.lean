import PlLaw.Ext

/-! DU/1994/214: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_214
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/70" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1994/36" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/802" => .uchylony
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1302" => .uchylony
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | "DU/2009/1323" => .uchylony
  | "DU/2010/523" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/729" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/2333" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/658" => .obowiazujacy
  | "DU/2024/1243" => .obowiazujacy
  | "DU/2024/1562" => .obowiazujacy
  | "DU/2024/1871" => .obowiazujacy
  | "DU/2025/1820" => .obowiazujacy
  | "DU/2025/1823" => .obowiazujacy
  | "DU/2026/26" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨25, "DU/1998/1118"⟩, ⟨35, "DU/2021/2333"⟩, ⟨37, "DU/1990/179"⟩, ⟨38, "DU/1990/462"⟩, ⟨39, "DU/1991/400"⟩, ⟨40, "DU/2002/676"⟩, ⟨41, "DU/2006/708"⟩, ⟨42, "DU/2006/710"⟩, ⟨43, "DU/2010/523"⟩, ⟨44, "DU/2016/1947"⟩, ⟨45, "DU/2018/138"⟩, ⟨46, "DU/2018/729"⟩, ⟨59, "DU/2023/658"⟩, ⟨80, "DU/1998/887"⟩, ⟨88, "DU/1960/168"⟩, ⟨120, "DU/1960/168"⟩, ⟨273, "DU/2016/2270"⟩, ⟨284, "DU/2016/1948"⟩, ⟨284, "DU/2016/1947"⟩, ⟨325, "DU/2021/2333"⟩, ⟨327, "DU/1990/179"⟩, ⟨328, "DU/1990/462"⟩, ⟨329, "DU/1991/400"⟩, ⟨330, "DU/2002/676"⟩, ⟨331, "DU/2006/708"⟩, ⟨332, "DU/2006/710"⟩, ⟨333, "DU/2010/523"⟩, ⟨334, "DU/2016/1947"⟩, ⟨335, "DU/2018/138"⟩, ⟨336, "DU/2018/729"⟩, ⟨356, "DU/2016/1948"⟩, ⟨363, "DU/2006/1592"⟩, ⟨422, "DU/2016/2270"⟩, ⟨436, "DU/1990/179"⟩, ⟨437, "DU/2002/676"⟩, ⟨438, "DU/1990/462"⟩, ⟨440, "DU/1991/400"⟩, ⟨441, "DU/2018/138"⟩, ⟨444, "DU/2006/709"⟩, ⟨451, "DU/2021/2333"⟩, ⟨451, "DU/1998/887"⟩, ⟨461, "DU/2016/2270"⟩, ⟨491, "DU/1994/36"⟩, ⟨496, "DU/1964/296"⟩, ⟨501, "DU/2020/2320"⟩, ⟨502, "DU/2020/2320"⟩, ⟨503, "DU/2020/2320"⟩, ⟨506, "DU/2020/2320"⟩, ⟨558, "DU/1998/887"⟩, ⟨560, "DU/1994/36"⟩, ⟨561, "DU/2001/1070"⟩, ⟨562, "DU/2016/177"⟩, ⟨565, "DU/1994/36"⟩, ⟨570, "DU/1998/887"⟩, ⟨571, "DU/1998/887"⟩, ⟨578, "DU/2023/1234"⟩, ⟨660, "DU/1998/887"⟩, ⟨697, "DU/2024/1871"⟩, ⟨698, "DU/2025/1820"⟩, ⟨703, "DU/2026/26"⟩, ⟨706, "DU/1997/943"⟩, ⟨710, "DU/2025/1823"⟩, ⟨716, "DU/2024/1243"⟩, ⟨717, "DU/2024/1562"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/1999/802"⟩, ⟨2, "DU/2009/1323"⟩, ⟨107, "DU/1991/442"⟩, ⟨283, "DU/1999/802"⟩, ⟨285, "DU/1999/802"⟩, ⟨310, "DU/1991/442"⟩, ⟨351, "DU/2003/1302"⟩, ⟨355, "DU/1999/802"⟩, ⟨439, "DU/2001/298"⟩, ⟨692, "DU/1959/70"⟩, ⟨696, "DU/1997/153"⟩, ⟨705, "DU/1997/153"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_214
