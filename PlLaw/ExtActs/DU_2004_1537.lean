import PlLaw.Ext

/-! DU/2004/1537: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_1537
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/484" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2002/1824" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/596" => .obowiazujacy
  | "DU/2003/1689" => .uchylony
  | "DU/2004/1207" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/959" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2000/1158"⟩, ⟨0, "DU/2002/253"⟩, ⟨0, "DU/2002/596"⟩, ⟨0, "DU/2002/1824"⟩, ⟨13, "DU/2004/1291"⟩, ⟨13, "DU/1997/484"⟩, ⟨14, "DU/2004/959"⟩, ⟨14, "DU/2004/1207"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨13, "DU/2003/1689"⟩, ⟨14, "DU/2004/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_1537
