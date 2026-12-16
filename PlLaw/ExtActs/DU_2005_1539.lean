import PlLaw.Ext

/-! DU/2005/1539: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_1539
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/871" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2024/1863" => .obowiazujacy
  | "DU/2025/146" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨13, "DU/2004/1546"⟩, ⟨19, "DU/2005/1538"⟩, ⟨52, "DU/2006/1119"⟩, ⟨53, "DU/2006/1119"⟩, ⟨84, "DU/2000/1037"⟩, ⟨105, "DU/1997/939"⟩, ⟨107, "DU/2015/978"⟩, ⟨108, "DU/2015/978"⟩, ⟨110, "DU/2000/1037"⟩, ⟨258, "DU/1960/168"⟩, ⟨267, "DU/1960/168"⟩, ⟨272, "DU/1960/168"⟩, ⟨337, "DU/2003/873"⟩, ⟨345, "DU/2022/1488"⟩, ⟨465, "DU/1994/591"⟩, ⟨467, "DU/1994/591"⟩, ⟨508, "DU/1994/591"⟩, ⟨508, "DU/2017/1089"⟩, ⟨520, "DU/2017/1089"⟩, ⟨525, "DU/2017/1089"⟩, ⟨615, "DU/2015/238"⟩, ⟨629, "DU/2004/871"⟩, ⟨665, "DU/1960/168"⟩, ⟨813, "DU/2000/1037"⟩, ⟨816, "DU/2000/1037"⟩, ⟨818, "DU/1994/591"⟩, ⟨827, "DU/2000/1037"⟩, ⟨837, "DU/2017/1089"⟩, ⟨866, "DU/1994/591"⟩, ⟨909, "DU/2000/1037"⟩, ⟨933, "DU/1997/939"⟩, ⟨970, "DU/1994/591"⟩, ⟨981, "DU/1994/591"⟩, ⟨982, "DU/1994/591"⟩, ⟨993, "DU/1994/591"⟩, ⟨1015, "DU/1994/591"⟩, ⟨1024, "DU/2000/1037"⟩, ⟨1026, "DU/2000/1037"⟩, ⟨1037, "DU/2000/1037"⟩, ⟨1038, "DU/2000/1037"⟩, ⟨1048, "DU/2000/1037"⟩, ⟨1061, "DU/2005/1537"⟩, ⟨1062, "DU/2005/1537"⟩, ⟨1081, "DU/2022/1488"⟩, ⟨1329, "DU/2024/1863"⟩, ⟨1336, "DU/2025/146"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1296, "DU/1997/754"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1539
