import PlLaw.Ext

/-! DU/2006/61: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_61
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2003/789" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨13, "DU/2003/789"⟩, ⟨15, "DU/2000/1037"⟩, ⟨18, "DU/2018/1089"⟩, ⟨19, "DU/2003/789"⟩, ⟨20, "DU/2003/789"⟩, ⟨27, "DU/2003/789"⟩, ⟨27, "DU/2011/13"⟩, ⟨28, "DU/2000/948"⟩, ⟨29, "DU/2000/948"⟩, ⟨31, "DU/2003/789"⟩, ⟨32, "DU/2000/948"⟩, ⟨38, "DU/2003/789"⟩, ⟨41, "DU/1994/627"⟩, ⟨42, "DU/2009/1240"⟩, ⟨76, "DU/2009/1240"⟩, ⟨82, "DU/1997/484"⟩, ⟨84, "DU/1997/484"⟩, ⟨96, "DU/2003/789"⟩, ⟨135, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨24, "DU/2003/1966"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_61
