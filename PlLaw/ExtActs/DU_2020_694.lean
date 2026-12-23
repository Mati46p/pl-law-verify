import PlLaw.Ext

/-! DU/2020/694: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_694
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2005/114" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2014/1146"⟩, ⟨5, "DU/2006/1658"⟩, ⟨15, "DU/2009/1240"⟩, ⟨24, "DU/2009/1240"⟩, ⟨45, "DU/2006/1658"⟩, ⟨46, "DU/2008/1227"⟩, ⟨60, "DU/2009/1240"⟩, ⟨61, "DU/1960/168"⟩, ⟨62, "DU/1960/168"⟩, ⟨65, "DU/1960/168"⟩, ⟨67, "DU/2009/1240"⟩, ⟨74, "DU/1998/576"⟩, ⟨75, "DU/2006/1658"⟩, ⟨76, "DU/2009/1240"⟩, ⟨77, "DU/2009/1240"⟩, ⟨78, "DU/2009/1240"⟩, ⟨80, "DU/2006/1658"⟩, ⟨81, "DU/2005/114"⟩, ⟨83, "DU/2006/1658"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨75, "DU/2004/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_694
