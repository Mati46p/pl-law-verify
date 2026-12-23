import PlLaw.Ext

/-! DU/2005/1539: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_1539
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/871" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2010/1700" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨13, "DU/2004/1546"⟩, ⟨19, "DU/2005/1538"⟩, ⟨51, "DU/2006/1119"⟩, ⟨52, "DU/2006/1119"⟩, ⟨84, "DU/2000/1037"⟩, ⟨105, "DU/1997/939"⟩, ⟨107, "DU/2015/978"⟩, ⟨108, "DU/2015/978"⟩, ⟨110, "DU/2000/1037"⟩, ⟨255, "DU/1960/168"⟩, ⟨264, "DU/1960/168"⟩, ⟨269, "DU/1960/168"⟩, ⟨334, "DU/2003/873"⟩, ⟨342, "DU/2022/1488"⟩, ⟨463, "DU/1994/591"⟩, ⟨464, "DU/1994/591"⟩, ⟨507, "DU/1994/591"⟩, ⟨508, "DU/2017/1089"⟩, ⟨520, "DU/2017/1089"⟩, ⟨525, "DU/2017/1089"⟩, ⟨615, "DU/2015/238"⟩, ⟨629, "DU/2004/871"⟩, ⟨665, "DU/1960/168"⟩, ⟨813, "DU/2000/1037"⟩, ⟨816, "DU/2000/1037"⟩, ⟨818, "DU/1994/591"⟩, ⟨827, "DU/2000/1037"⟩, ⟨837, "DU/2017/1089"⟩, ⟨866, "DU/1994/591"⟩, ⟨912, "DU/2000/1037"⟩, ⟨935, "DU/1997/939"⟩, ⟨972, "DU/1994/591"⟩, ⟨983, "DU/1994/591"⟩, ⟨984, "DU/1994/591"⟩, ⟨993, "DU/2018/646"⟩, ⟨1016, "DU/2002/1679"⟩, ⟨1018, "DU/1964/296"⟩, ⟨1022, "DU/1994/591"⟩, ⟨1029, "DU/2010/1700"⟩, ⟨1029, "DU/1994/591"⟩, ⟨1033, "DU/1994/591"⟩, ⟨1055, "DU/1994/591"⟩, ⟨1064, "DU/2000/1037"⟩, ⟨1066, "DU/2000/1037"⟩, ⟨1077, "DU/2000/1037"⟩, ⟨1078, "DU/2000/1037"⟩, ⟨1089, "DU/2000/1037"⟩, ⟨1092, "DU/2021/1641"⟩, ⟨1093, "DU/2021/1641"⟩, ⟨1126, "DU/2005/1537"⟩, ⟨1127, "DU/2005/1537"⟩, ⟨1144, "DU/2022/1488"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1377, "DU/1997/754"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1539
