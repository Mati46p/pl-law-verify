import PlLaw.Ext

/-! DU/2003/1840: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1840
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/31" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/2000/1228" => .obowiazujacy
  | "DU/2002/1177" => .uchylony
  | "DU/2002/1683" => .obowiazujacy
  | "DU/2002/447" => .uchylony
  | "DU/2002/84" => .uchylony
  | "DU/2003/1039" => .obowiazujacy
  | "DU/2003/1537" => .uchylony
  | "DU/2003/874" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1994/600"⟩, ⟨9, "DU/2002/1683"⟩, ⟨9, "DU/2003/874"⟩, ⟨9, "DU/2003/1039"⟩, ⟨9, "DU/1991/31"⟩, ⟨10, "DU/2000/1228"⟩, ⟨68, "DU/1997/926"⟩, ⟨83, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨9, "DU/2002/84"⟩, ⟨11, "DU/2002/1177"⟩, ⟨11, "DU/2003/1537"⟩, ⟨27, "DU/2002/1177"⟩, ⟨27, "DU/2003/1537"⟩, ⟨28, "DU/1999/1178"⟩, ⟨31, "DU/2002/447"⟩, ⟨31, "DU/1997/754"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1840
