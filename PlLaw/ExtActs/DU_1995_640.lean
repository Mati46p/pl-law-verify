import PlLaw.Ext

/-! DU/1995/640: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_640
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/214" => .obowiazujacy
  | "DU/1988/132" => .obowiazujacy
  | "DU/1989/178" => .obowiazujacy
  | "DU/1989/24" => .uchylony
  | "DU/1990/121" => .obowiazujacy
  | "DU/1990/96" => .uchylony
  | "DU/1991/18" => .uchylony
  | "DU/1991/227" => .uchylony
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1993/205" => .uchylony
  | "DU/1993/344" => .uchylony
  | "DU/1994/344" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/685" => .uchylony
  | "DU/1995/390" => .uchylony
  | "DU/1995/601" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨12, "DU/1995/601"⟩, ⟨15, "DU/1982/214"⟩, ⟨15, "DU/1984/187"⟩, ⟨15, "DU/1988/132"⟩, ⟨15, "DU/1989/178"⟩, ⟨15, "DU/1990/121"⟩, ⟨15, "DU/1991/234"⟩, ⟨15, "DU/1991/400"⟩, ⟨15, "DU/1991/425"⟩, ⟨15, "DU/1992/254"⟩, ⟨15, "DU/1992/451"⟩, ⟨15, "DU/1994/704"⟩, ⟨18, "DU/1994/591"⟩, ⟨18, "DU/1995/601"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1993/205"⟩, ⟨12, "DU/1990/96"⟩, ⟨12, "DU/1991/227"⟩, ⟨12, "DU/1993/205"⟩, ⟨15, "DU/1989/24"⟩, ⟨18, "DU/1993/344"⟩, ⟨18, "DU/1994/344"⟩, ⟨18, "DU/1994/685"⟩, ⟨18, "DU/1995/390"⟩, ⟨18, "DU/1991/18"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_640
