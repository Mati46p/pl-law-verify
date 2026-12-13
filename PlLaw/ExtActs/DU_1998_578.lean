import PlLaw.Ext

/-! DU/1998/578: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1998_578
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1989/104" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1994/344" => .uchylony
  | "DU/1994/645" => .uchylony
  | "DU/1995/488" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1996/74" => .uchylony
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/734" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/775" => .obowiazujacy
  | "DU/1997/777" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨132, "DU/1996/261"⟩, ⟨132, "DU/1996/496"⟩, ⟨132, "DU/1996/622"⟩, ⟨132, "DU/1997/43"⟩, ⟨132, "DU/1997/679"⟩, ⟨132, "DU/1997/686"⟩, ⟨132, "DU/1997/734"⟩, ⟨132, "DU/1997/775"⟩, ⟨132, "DU/1990/95"⟩, ⟨324, "DU/1997/777"⟩, ⟨380, "DU/1989/104"⟩, ⟨380, "DU/1990/86"⟩, ⟨380, "DU/1996/118"⟩, ⟨380, "DU/1997/769"⟩, ⟨395, "DU/1960/168"⟩, ⟨404, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨132, "DU/1996/74"⟩, ⟨324, "DU/1994/344"⟩, ⟨324, "DU/1994/645"⟩, ⟨324, "DU/1995/488"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1998_578
