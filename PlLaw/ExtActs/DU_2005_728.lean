import PlLaw.Ext

/-! DU/2005/728: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_728
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/24" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/25" => .uchylony
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/1188" => .uchylony
  | "DU/2004/2407" => .obowiazujacy
  | "DU/2004/2531" => .uchylony
  | "DU/2004/353" => .uchylony
  | "DU/2005/141" => .obowiazujacy
  | "DU/2005/60" => .uchylony
  | "DU/2005/727" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2005/141"⟩, ⟨0, "DU/1993/34"⟩, ⟨13, "DU/2002/1679"⟩, ⟨13, "DU/2004/2407"⟩, ⟨29, "DU/1998/1118"⟩, ⟨30, "DU/1997/776"⟩, ⟨31, "DU/1991/24"⟩, ⟨59, "DU/2005/727"⟩, ⟨59, "DU/1997/926"⟩, ⟨83, "DU/2005/141"⟩, ⟨83, "DU/1993/34"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2004/2531"⟩, ⟨29, "DU/2004/353"⟩, ⟨31, "DU/1998/25"⟩, ⟨43, "DU/2003/1188"⟩, ⟨59, "DU/2005/60"⟩, ⟨83, "DU/2004/2531"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_728
