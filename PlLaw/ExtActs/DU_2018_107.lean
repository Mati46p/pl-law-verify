import PlLaw.Ext

/-! DU/2018/107: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_107
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1999/999" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2012/161" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2016/1827" => .uchylony
  | "DU/2016/195" => .obowiazujacy
  | "DU/2016/868" => .obowiazujacy
  | "DU/2017/1065" => .uchylony
  | "DU/2017/1292" => .obowiazujacy
  | "DU/2017/1462" => .uchylony
  | "DU/2017/1851" => .uchylony
  | "DU/2017/1938" => .uchylony
  | "DU/2017/1952" => .uchylony
  | "DU/2017/2110" => .obowiazujacy
  | "DU/2017/2168" => .uchylony
  | "DU/2017/2206" => .uchylony
  | "DU/2017/2217" => .obowiazujacy
  | "DU/2017/2282" => .obowiazujacy
  | "DU/2017/2290" => .obowiazujacy
  | "DU/2017/2361" => .obowiazujacy
  | "DU/2017/2486" => .obowiazujacy
  | "DU/2017/697" => .uchylony
  | "DU/2018/51" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/2282"⟩, ⟨0, "DU/2013/1650"⟩, ⟨298, "DU/2003/1176"⟩, ⟨309, "DU/2003/2255"⟩, ⟨319, "DU/2017/2290"⟩, ⟨319, "DU/2017/2486"⟩, ⟨322, "DU/2017/2110"⟩, ⟨322, "DU/2017/2217"⟩, ⟨322, "DU/2017/2361"⟩, ⟨322, "DU/2017/2434"⟩, ⟨322, "DU/2004/2135"⟩, ⟨323, "DU/2006/1635"⟩, ⟨326, "DU/2012/161"⟩, ⟨326, "DU/1999/999"⟩, ⟨327, "DU/2017/1292"⟩, ⟨327, "DU/2017/2217"⟩, ⟨327, "DU/2011/887"⟩, ⟨330, "DU/2016/195"⟩, ⟨331, "DU/2016/868"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/2206"⟩, ⟨298, "DU/2018/51"⟩, ⟨309, "DU/2017/1952"⟩, ⟨310, "DU/2017/1065"⟩, ⟨310, "DU/2004/1001"⟩, ⟨319, "DU/2017/2168"⟩, ⟨319, "DU/2004/1807"⟩, ⟨322, "DU/2017/1938"⟩, ⟨323, "DU/2016/1827"⟩, ⟨326, "DU/2017/1462"⟩, ⟨327, "DU/2017/697"⟩, ⟨330, "DU/2017/1851"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_107
