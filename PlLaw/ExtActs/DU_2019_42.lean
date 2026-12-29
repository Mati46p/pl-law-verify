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
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2007/905" => .obowiazujacy
  | "DU/2011/551" => .uchylony
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/831" => .obowiazujacy
  | "DU/2018/9" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2015/478"⟩, ⟨3, "DU/1997/348"⟩, ⟨4, "DU/1997/348"⟩, ⟨6, "DU/1997/348"⟩, ⟨7, "DU/1997/348"⟩, ⟨8, "DU/1997/348"⟩, ⟨9, "DU/2015/478"⟩, ⟨12, "DU/1997/348"⟩, ⟨22, "DU/1997/348"⟩, ⟨23, "DU/1997/348"⟩, ⟨24, "DU/2015/478"⟩, ⟨25, "DU/2007/905"⟩, ⟨26, "DU/1997/348"⟩, ⟨27, "DU/1997/348"⟩, ⟨28, "DU/1997/348"⟩, ⟨29, "DU/1997/348"⟩, ⟨62, "DU/1997/348"⟩, ⟨63, "DU/1997/348"⟩, ⟨65, "DU/1997/348"⟩, ⟨66, "DU/1997/348"⟩, ⟨68, "DU/1997/348"⟩, ⟨69, "DU/1997/348"⟩, ⟨70, "DU/2016/831"⟩, ⟨71, "DU/2015/478"⟩, ⟨73, "DU/1997/348"⟩, ⟨75, "DU/2006/1199"⟩, ⟨86, "DU/1960/168"⟩, ⟨88, "DU/1964/296"⟩, ⟨94, "DU/2015/478"⟩, ⟨96, "DU/1994/414"⟩, ⟨96, "DU/2000/1321"⟩, ⟨110, "DU/2000/1321"⟩, ⟨125, "DU/2006/1199"⟩, ⟨139, "DU/2006/1199"⟩, ⟨148, "DU/2000/1099"⟩, ⟨148, "DU/2005/1538"⟩, ⟨153, "DU/2018/9"⟩, ⟨155, "DU/2015/478"⟩, ⟨157, "DU/2015/478"⟩, ⟨158, "DU/2015/478"⟩, ⟨159, "DU/1997/348"⟩, ⟨160, "DU/1997/348"⟩, ⟨173, "DU/2018/9"⟩, ⟨174, "DU/2007/905"⟩, ⟨176, "DU/2004/1291"⟩, ⟨873, "DU/2015/478"⟩, ⟨874, "DU/2015/478"⟩, ⟨875, "DU/2015/478"⟩, ⟨891, "DU/1997/348"⟩, ⟨903, "DU/1992/86"⟩, ⟨903, "DU/1997/348"⟩, ⟨921, "DU/2007/905"⟩, ⟨956, "DU/2004/1291"⟩, ⟨957, "DU/2004/1291"⟩, ⟨993, "DU/1997/348"⟩, ⟨1012, "DU/1960/168"⟩, ⟨1038, "DU/2000/1099"⟩, ⟨1039, "DU/2005/1538"⟩, ⟨1055, "DU/1997/348"⟩, ⟨1088, "DU/2018/9"⟩, ⟨1090, "DU/2015/478"⟩, ⟨1092, "DU/2015/478"⟩, ⟨1093, "DU/2015/478"⟩, ⟨1118, "DU/2000/1099"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨70, "DU/2011/551"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_42
