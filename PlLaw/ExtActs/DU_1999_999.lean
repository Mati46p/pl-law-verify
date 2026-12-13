import PlLaw.Ext

/-! DU/1999/999: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1999_999
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1945/324" => .uchylony
  | "DU/1964/93" => .obowiazujacy
  | "DU/1984/24" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1990/173" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1995/701" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/542" => .obowiazujacy
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/469" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1999/484" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨38, "DU/1964/93"⟩, ⟨52, "DU/1997/943"⟩, ⟨52, "DU/1999/484"⟩, ⟨63, "DU/1994/83"⟩, ⟨63, "DU/1994/170"⟩, ⟨63, "DU/1997/272"⟩, ⟨63, "DU/1997/554"⟩, ⟨65, "DU/1984/24"⟩, ⟨65, "DU/1989/187"⟩, ⟨65, "DU/1990/173"⟩, ⟨65, "DU/1996/542"⟩, ⟨65, "DU/1997/554"⟩, ⟨65, "DU/1997/770"⟩, ⟨68, "DU/1993/34"⟩, ⟨68, "DU/1995/335"⟩, ⟨68, "DU/1995/701"⟩, ⟨68, "DU/1996/496"⟩, ⟨68, "DU/1997/554"⟩, ⟨68, "DU/1997/770"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨52, "DU/1997/469"⟩, ⟨65, "DU/1988/324"⟩, ⟨65, "DU/1991/442"⟩, ⟨71, "DU/1945/324"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1999_999
