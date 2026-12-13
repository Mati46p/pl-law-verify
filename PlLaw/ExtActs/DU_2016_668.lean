import PlLaw.Ext

/-! DU/2016/668: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_668
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2009/1705" => .obowiazujacy
  | "DU/2009/458" => .obowiazujacy
  | "DU/2011/1206" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2012/176" => .obowiazujacy
  | "DU/2013/1265" => .obowiazujacy
  | "DU/2014/1114" => .uchylony
  | "DU/2014/1198" => .obowiazujacy
  | "DU/2014/191" => .uchylony
  | "DU/2015/1045" => .obowiazujacy
  | "DU/2015/1268" => .obowiazujacy
  | "DU/2015/1418" => .obowiazujacy
  | "DU/2015/1607" => .obowiazujacy
  | "DU/2015/2156" => .uchylony
  | "DU/2015/357" => .obowiazujacy
  | "DU/2015/45" => .uchylony
  | "DU/2015/855" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2016/35" => .obowiazujacy
  | "DU/2016/352" => .uchylony
  | "DU/2016/64" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2014/1198"⟩, ⟨0, "DU/2015/357"⟩, ⟨0, "DU/2015/1268"⟩, ⟨0, "DU/2015/1418"⟩, ⟨0, "DU/1982/19"⟩, ⟨19, "DU/2016/35"⟩, ⟨19, "DU/2016/64"⟩, ⟨19, "DU/2016/195"⟩, ⟨19, "DU/1991/425"⟩, ⟨22, "DU/2009/458"⟩, ⟨22, "DU/2009/1705"⟩, ⟨22, "DU/2011/1206"⟩, ⟨22, "DU/2012/176"⟩, ⟨22, "DU/2013/1265"⟩, ⟨22, "DU/2015/357"⟩, ⟨23, "DU/2015/357"⟩, ⟨23, "DU/2015/855"⟩, ⟨23, "DU/2015/1045"⟩, ⟨23, "DU/2015/1607"⟩, ⟨23, "DU/2016/35"⟩, ⟨23, "DU/2011/814"⟩, ⟨26, "DU/2014/1198"⟩, ⟨26, "DU/2015/357"⟩, ⟨26, "DU/2016/35"⟩, ⟨27, "DU/2016/35"⟩, ⟨42, "DU/2005/565"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2014/191"⟩, ⟨19, "DU/2015/2156"⟩, ⟨23, "DU/2015/45"⟩, ⟨42, "DU/2014/1114"⟩, ⟨42, "DU/2016/352"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_668
