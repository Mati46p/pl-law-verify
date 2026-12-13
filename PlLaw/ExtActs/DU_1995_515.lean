import PlLaw.Ext

/-! DU/1995/515: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_515
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1983/35" => .uchylony
  | "DU/1986/70" => .uchylony
  | "DU/1987/180" => .obowiazujacy
  | "DU/1987/202" => .uchylony
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/180" => .uchylony
  | "DU/1990/181" => .uchylony
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/28" => .uchylony
  | "DU/1991/422" => .uchylony
  | "DU/1991/461" => .obowiazujacy
  | "DU/1992/114" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/41" => .uchylony
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/418" => .uchylony
  | "DU/1995/163" => .uchylony
  | "DU/1995/17" => .uchylony
  | "DU/1995/368" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/1990/462"⟩, ⟨7, "DU/1990/179"⟩, ⟨7, "DU/1991/461"⟩, ⟨7, "DU/1992/254"⟩, ⟨7, "DU/1994/214"⟩, ⟨120, "DU/1991/461"⟩, ⟨120, "DU/1992/254"⟩, ⟨120, "DU/1994/214"⟩, ⟨208, "DU/1990/462"⟩, ⟨208, "DU/1992/254"⟩, ⟨208, "DU/1993/52"⟩, ⟨208, "DU/1994/214"⟩, ⟨314, "DU/1987/180"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1990/181"⟩, ⟨7, "DU/1991/422"⟩, ⟨7, "DU/1995/17"⟩, ⟨7, "DU/1995/163"⟩, ⟨120, "DU/1990/180"⟩, ⟨120, "DU/1991/422"⟩, ⟨120, "DU/1995/17"⟩, ⟨120, "DU/1995/163"⟩, ⟨208, "DU/1991/422"⟩, ⟨208, "DU/1995/17"⟩, ⟨208, "DU/1995/163"⟩, ⟨313, "DU/1992/41"⟩, ⟨313, "DU/1992/114"⟩, ⟨313, "DU/1983/35"⟩, ⟨314, "DU/1986/70"⟩, ⟨314, "DU/1991/28"⟩, ⟨314, "DU/1994/418"⟩, ⟨321, "DU/1987/202"⟩, ⟨322, "DU/1995/368"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_515
