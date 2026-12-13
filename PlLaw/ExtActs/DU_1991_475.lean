import PlLaw.Ext

/-! DU/1991/475: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_475
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1980/111" => .uchylony
  | "DU/1982/289" => .uchylony
  | "DU/1984/268" => .obowiazujacy
  | "DU/1985/50" => .uchylony
  | "DU/1988/325" => .uchylony
  | "DU/1989/176" => .uchylony
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/23" => .uchylony
  | "DU/1989/443" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/518" => .uchylony
  | "DU/1991/150" => .uchylony
  | "DU/1991/18" => .uchylony
  | "DU/1991/421" => .uchylony
  | "DU/1991/442" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨19, "DU/1984/268"⟩, ⟨19, "DU/1989/192"⟩, ⟨19, "DU/1989/443"⟩, ⟨19, "DU/1990/198"⟩, ⟨22, "DU/1991/464"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1990/518"⟩, ⟨19, "DU/1980/111"⟩, ⟨19, "DU/1982/289"⟩, ⟨19, "DU/1985/50"⟩, ⟨19, "DU/1988/325"⟩, ⟨19, "DU/1989/23"⟩, ⟨19, "DU/1989/176"⟩, ⟨19, "DU/1991/442"⟩, ⟨22, "DU/1991/18"⟩, ⟨22, "DU/1991/150"⟩, ⟨22, "DU/1991/421"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_475
