import PlLaw.Ext

/-! DU/1996/409: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_409
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1984/268" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/85" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/3" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1993/431"⟩, ⟨0, "DU/1994/3"⟩, ⟨0, "DU/1984/268"⟩, ⟨20, "DU/1991/444"⟩, ⟨20, "DU/1992/85"⟩, ⟨20, "DU/1992/254"⟩, ⟨20, "DU/1994/3"⟩, ⟨20, "DU/1994/627"⟩, ⟨20, "DU/1995/713"⟩, ⟨31, "DU/1991/31"⟩, ⟨31, "DU/1991/444"⟩, ⟨31, "DU/1992/86"⟩, ⟨31, "DU/1994/600"⟩, ⟨63, "DU/1991/492"⟩, ⟨63, "DU/1992/254"⟩, ⟨63, "DU/1994/415"⟩, ⟨63, "DU/1995/713"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := by decide +kernel

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := by decide +kernel

end PlLaw.ExtActs.DU_1996_409
