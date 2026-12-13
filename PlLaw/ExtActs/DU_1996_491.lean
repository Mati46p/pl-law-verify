import PlLaw.Ext

/-! DU/1996/491: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_491
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/422" => .uchylony
  | "DU/1991/461" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/426" => .uchylony
  | "DU/1994/214" => .obowiazujacy
  | "DU/1995/163" => .uchylony
  | "DU/1995/17" => .uchylony
  | "DU/1995/184" => .uchylony
  | "DU/1995/515" => .obowiazujacy
  | "DU/1995/729" => .uchylony
  | "DU/1996/269" => .obowiazujacy
  | "DU/1996/488" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨42, "DU/1990/179"⟩, ⟨42, "DU/1991/461"⟩, ⟨42, "DU/1992/254"⟩, ⟨42, "DU/1994/214"⟩, ⟨42, "DU/1995/515"⟩, ⟨42, "DU/1996/269"⟩, ⟨44, "DU/1990/462"⟩, ⟨44, "DU/1992/254"⟩, ⟨44, "DU/1993/52"⟩, ⟨44, "DU/1994/214"⟩, ⟨44, "DU/1995/515"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨29, "DU/1992/426"⟩, ⟨29, "DU/1995/184"⟩, ⟨29, "DU/1995/729"⟩, ⟨29, "DU/1996/488"⟩, ⟨42, "DU/1991/422"⟩, ⟨42, "DU/1995/17"⟩, ⟨42, "DU/1995/163"⟩, ⟨44, "DU/1991/422"⟩, ⟨44, "DU/1995/17"⟩, ⟨44, "DU/1995/163"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_491
