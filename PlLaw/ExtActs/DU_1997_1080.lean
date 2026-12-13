import PlLaw.Ext

/-! DU/1997/1080: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_1080
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/141" => .uchylony
  | "DU/1989/192" => .obowiazujacy
  | "DU/1991/18" => .uchylony
  | "DU/1991/450" => .uchylony
  | "DU/1993/344" => .uchylony
  | "DU/1994/344" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/685" => .uchylony
  | "DU/1995/390" => .uchylony
  | "DU/1995/601" => .obowiazujacy
  | "DU/1995/640" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/1996/402" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/621" => .obowiazujacy
  | "DU/1996/647" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/775" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/1994/591"⟩, ⟨5, "DU/1995/601"⟩, ⟨5, "DU/1995/640"⟩, ⟨5, "DU/1996/496"⟩, ⟨5, "DU/1996/621"⟩, ⟨5, "DU/1997/348"⟩, ⟨5, "DU/1997/484"⟩, ⟨5, "DU/1997/770"⟩, ⟨5, "DU/1997/775"⟩, ⟨5, "DU/1997/926"⟩, ⟨5, "DU/1997/943"⟩, ⟨45, "DU/1996/350"⟩, ⟨45, "DU/1996/638"⟩, ⟨45, "DU/1997/604"⟩, ⟨45, "DU/1997/679"⟩, ⟨45, "DU/1997/770"⟩, ⟨48, "DU/1989/192"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5, "DU/1993/344"⟩, ⟨5, "DU/1994/344"⟩, ⟨5, "DU/1994/685"⟩, ⟨5, "DU/1995/390"⟩, ⟨5, "DU/1996/402"⟩, ⟨5, "DU/1996/647"⟩, ⟨5, "DU/1997/883"⟩, ⟨5, "DU/1991/18"⟩, ⟨45, "DU/1997/153"⟩, ⟨48, "DU/1985/141"⟩, ⟨48, "DU/1991/450"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_1080
