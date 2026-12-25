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
  | "DU/1997/164" => .obowiazujacy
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
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨26, "DU/1998/1118"⟩, ⟨36, "DU/2021/2333"⟩, ⟨38, "DU/1990/179"⟩, ⟨39, "DU/1990/462"⟩, ⟨40, "DU/1991/400"⟩, ⟨41, "DU/2002/676"⟩, ⟨42, "DU/2006/708"⟩, ⟨43, "DU/2006/710"⟩, ⟨44, "DU/2010/523"⟩, ⟨45, "DU/2016/1947"⟩, ⟨46, "DU/2018/138"⟩, ⟨47, "DU/2018/729"⟩, ⟨60, "DU/2023/658"⟩, ⟨81, "DU/1998/887"⟩, ⟨89, "DU/1960/168"⟩, ⟨121, "DU/1960/168"⟩, ⟨275, "DU/2016/2270"⟩, ⟨286, "DU/2016/1948"⟩, ⟨286, "DU/2016/1947"⟩, ⟨325, "DU/1997/164"⟩, ⟨327, "DU/2021/2333"⟩, ⟨329, "DU/1990/179"⟩, ⟨330, "DU/1990/462"⟩, ⟨331, "DU/1991/400"⟩, ⟨332, "DU/2002/676"⟩, ⟨333, "DU/2006/708"⟩, ⟨334, "DU/2006/710"⟩, ⟨335, "DU/2010/523"⟩, ⟨336, "DU/2016/1947"⟩, ⟨337, "DU/2018/138"⟩, ⟨338, "DU/2018/729"⟩, ⟨356, "DU/2016/1948"⟩, ⟨364, "DU/2006/1592"⟩, ⟨422, "DU/2016/2270"⟩, ⟨435, "DU/1990/179"⟩, ⟨436, "DU/2002/676"⟩, ⟨437, "DU/1990/462"⟩, ⟨439, "DU/1991/400"⟩, ⟨440, "DU/2018/138"⟩, ⟨442, "DU/2006/709"⟩, ⟨449, "DU/2021/2333"⟩, ⟨459, "DU/2016/2270"⟩, ⟨490, "DU/1994/36"⟩, ⟨496, "DU/1964/296"⟩, ⟨501, "DU/2020/2320"⟩, ⟨502, "DU/2020/2320"⟩, ⟨503, "DU/2020/2320"⟩, ⟨506, "DU/2020/2320"⟩, ⟨557, "DU/1998/887"⟩, ⟨559, "DU/1994/36"⟩, ⟨560, "DU/2001/1070"⟩, ⟨561, "DU/2016/177"⟩, ⟨564, "DU/1994/36"⟩, ⟨568, "DU/1998/887"⟩, ⟨569, "DU/1998/887"⟩, ⟨575, "DU/2023/1234"⟩, ⟨657, "DU/1998/887"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/1999/802"⟩, ⟨2, "DU/2009/1323"⟩, ⟨107, "DU/1991/442"⟩, ⟨285, "DU/1999/802"⟩, ⟨287, "DU/1999/802"⟩, ⟨311, "DU/1991/442"⟩, ⟨352, "DU/2003/1302"⟩, ⟨355, "DU/1999/802"⟩, ⟨438, "DU/2001/298"⟩, ⟨694, "DU/1959/70"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_214
