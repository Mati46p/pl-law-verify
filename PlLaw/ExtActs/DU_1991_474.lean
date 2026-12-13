import PlLaw.Ext

/-! DU/1991/474: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_474
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/280" => .uchylony
  | "DU/1975/232" => .uchylony
  | "DU/1976/235" => .uchylony
  | "DU/1983/143" => .uchylony
  | "DU/1983/146" => .uchylony
  | "DU/1985/15" => .uchylony
  | "DU/1986/202" => .uchylony
  | "DU/1989/137" => .uchylony
  | "DU/1989/169" => .obowiazujacy
  | "DU/1989/190" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/21" => .uchylony
  | "DU/1989/250" => .uchylony
  | "DU/1989/441" => .uchylony
  | "DU/1990/206" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/450" => .uchylony
  | "DU/1991/457" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1989/192"⟩, ⟨1, "DU/1989/169"⟩, ⟨1, "DU/1989/190"⟩, ⟨1, "DU/1990/206"⟩, ⟨7, "DU/1990/206"⟩, ⟨15, "DU/1990/206"⟩, ⟨15, "DU/1991/24"⟩, ⟨16, "DU/1990/206"⟩, ⟨16, "DU/1991/24"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1983/143"⟩, ⟨0, "DU/1985/15"⟩, ⟨0, "DU/1986/202"⟩, ⟨0, "DU/1989/21"⟩, ⟨0, "DU/1991/450"⟩, ⟨0, "DU/1991/457"⟩, ⟨0, "DU/1974/280"⟩, ⟨1, "DU/1983/146"⟩, ⟨1, "DU/1975/232"⟩, ⟨7, "DU/1989/250"⟩, ⟨7, "DU/1976/235"⟩, ⟨15, "DU/1989/137"⟩, ⟨15, "DU/1989/441"⟩, ⟨15, "DU/1991/450"⟩, ⟨15, "DU/1986/202"⟩, ⟨16, "DU/1989/137"⟩, ⟨16, "DU/1989/441"⟩, ⟨16, "DU/1991/450"⟩, ⟨16, "DU/1986/202"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_474
