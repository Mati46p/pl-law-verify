import PlLaw.Ext

/-! DU/2019/42: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_42
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2007/905" => .obowiazujacy
  | "DU/2011/551" => .uchylony
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/831" => .obowiazujacy
  | "DU/2018/9" => .obowiazujacy
  | "DU/2024/1847" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2015/478"⟩, ⟨3, "DU/1997/348"⟩, ⟨5, "DU/1997/348"⟩, ⟨6, "DU/2015/478"⟩, ⟨8, "DU/1997/348"⟩, ⟨19, "DU/1997/348"⟩, ⟨20, "DU/1997/348"⟩, ⟨21, "DU/2015/478"⟩, ⟨23, "DU/1997/348"⟩, ⟨24, "DU/1997/348"⟩, ⟨25, "DU/1997/348"⟩, ⟨26, "DU/1997/348"⟩, ⟨56, "DU/1997/348"⟩, ⟨57, "DU/1997/348"⟩, ⟨59, "DU/1997/348"⟩, ⟨60, "DU/1997/348"⟩, ⟨62, "DU/1997/348"⟩, ⟨63, "DU/1997/348"⟩, ⟨64, "DU/2016/831"⟩, ⟨66, "DU/2015/478"⟩, ⟨67, "DU/1997/348"⟩, ⟨69, "DU/2006/1199"⟩, ⟨80, "DU/1960/168"⟩, ⟨82, "DU/1964/296"⟩, ⟨88, "DU/2015/478"⟩, ⟨90, "DU/1994/414"⟩, ⟨90, "DU/2000/1321"⟩, ⟨101, "DU/2000/1321"⟩, ⟨107, "DU/2006/1199"⟩, ⟨119, "DU/2006/1199"⟩, ⟨129, "DU/2000/1099"⟩, ⟨129, "DU/2005/1538"⟩, ⟨134, "DU/2018/9"⟩, ⟨136, "DU/2015/478"⟩, ⟨137, "DU/2015/478"⟩, ⟨138, "DU/2015/478"⟩, ⟨139, "DU/2015/478"⟩, ⟨139, "DU/1997/348"⟩, ⟨152, "DU/2018/9"⟩, ⟨153, "DU/2007/905"⟩, ⟨155, "DU/2004/1291"⟩, ⟨831, "DU/2015/478"⟩, ⟨832, "DU/2015/478"⟩, ⟨833, "DU/2015/478"⟩, ⟨852, "DU/1997/348"⟩, ⟨866, "DU/1992/86"⟩, ⟨866, "DU/1997/348"⟩, ⟨886, "DU/2007/905"⟩, ⟨922, "DU/2004/1291"⟩, ⟨923, "DU/2004/1291"⟩, ⟨965, "DU/1997/348"⟩, ⟨984, "DU/1960/168"⟩, ⟨1010, "DU/2000/1099"⟩, ⟨1011, "DU/2005/1538"⟩, ⟨1028, "DU/1997/348"⟩, ⟨1062, "DU/2018/9"⟩, ⟨1065, "DU/2015/478"⟩, ⟨1066, "DU/2015/478"⟩, ⟨1067, "DU/2015/478"⟩, ⟨1089, "DU/2000/1099"⟩, ⟨1161, "DU/2024/1847"⟩, ⟨1166, "DU/2016/831"⟩, ⟨1185, "DU/1997/348"⟩, ⟨1186, "DU/2001/627"⟩, ⟨1187, "DU/2015/478"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨64, "DU/2011/551"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_42
