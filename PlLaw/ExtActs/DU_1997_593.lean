import PlLaw.Ext

/-! DU/1997/593: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_593
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1951/466" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1989/158" => .uchylony
  | "DU/1991/178" => .uchylony
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/628" => .obowiazujacy
  | "DU/2001/763" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨49, "DU/1974/141"⟩, ⟨50, "DU/1974/141"⟩, ⟨54, "DU/2008/1570"⟩, ⟨90, "DU/1974/141"⟩, ⟨95, "DU/1974/141"⟩, ⟨110, "DU/1974/141"⟩, ⟨111, "DU/1974/141"⟩, ⟨123, "DU/1974/141"⟩, ⟨151, "DU/1974/141"⟩, ⟨159, "DU/1974/141"⟩, ⟨161, "DU/1974/141"⟩, ⟨169, "DU/1997/152"⟩, ⟨170, "DU/2001/763"⟩, ⟨180, "DU/1974/141"⟩, ⟨191, "DU/1997/628"⟩, ⟨191, "DU/1974/141"⟩, ⟨196, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨168, "DU/1991/178"⟩, ⟨169, "DU/1989/158"⟩, ⟨213, "DU/1951/466"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_593
