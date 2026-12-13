import PlLaw.Ext

/-! DU/1996/350: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_350
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1980/18" => .obowiazujacy
  | "DU/1981/101" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1982/84" => .obowiazujacy
  | "DU/1985/100" => .obowiazujacy
  | "DU/1985/173" => .uchylony
  | "DU/1985/262" => .uchylony
  | "DU/1985/98" => .uchylony
  | "DU/1987/123" => .obowiazujacy
  | "DU/1989/178" => .obowiazujacy
  | "DU/1990/199" => .obowiazujacy
  | "DU/1991/443" => .obowiazujacy
  | "DU/1991/79" => .uchylony
  | "DU/1992/274" => .uchylony
  | "DU/1993/1" => .uchylony
  | "DU/1993/172" => .uchylony
  | "DU/1995/163" => .uchylony
  | "DU/1995/18" => .uchylony
  | "DU/1995/701" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨145, "DU/1981/101"⟩, ⟨172, "DU/1974/141"⟩, ⟨198, "DU/1964/296"⟩, ⟨199, "DU/1980/18"⟩, ⟨199, "DU/1985/100"⟩, ⟨199, "DU/1990/60"⟩, ⟨199, "DU/1990/199"⟩, ⟨200, "DU/1981/101"⟩, ⟨200, "DU/1982/214"⟩, ⟨200, "DU/1987/123"⟩, ⟨200, "DU/1989/178"⟩, ⟨200, "DU/1991/443"⟩, ⟨200, "DU/1995/701"⟩, ⟨201, "DU/1982/84"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨200, "DU/1985/98"⟩, ⟨200, "DU/1985/262"⟩, ⟨200, "DU/1993/1"⟩, ⟨200, "DU/1995/163"⟩, ⟨201, "DU/1993/172"⟩, ⟨204, "DU/1992/274"⟩, ⟨204, "DU/1995/18"⟩, ⟨218, "DU/1991/79"⟩, ⟨218, "DU/1985/173"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_350
