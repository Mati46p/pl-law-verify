import PlLaw.Ext

/-! DU/2011/1206: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1206
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/1989/92" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/2002/979" => .uchylony
  | "DU/2003/1304" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2572" => .uchylony
  | "DU/2006/674" => .uchylony
  | "DU/2008/415" => .uchylony
  | "DU/2009/1705" => .obowiazujacy
  | "DU/2009/33" => .obowiazujacy
  | "DU/2009/458" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/425"⟩, ⟨70, "DU/1982/19"⟩, ⟨76, "DU/2003/1304"⟩, ⟨76, "DU/2009/33"⟩, ⟨76, "DU/1989/92"⟩, ⟨88, "DU/2009/458"⟩, ⟨88, "DU/2009/1705"⟩, ⟨89, "DU/2011/814"⟩, ⟨148, "DU/1982/19"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2004/2572"⟩, ⟨70, "DU/2006/674"⟩, ⟨76, "DU/2002/979"⟩, ⟨79, "DU/2008/415"⟩, ⟨79, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1206
