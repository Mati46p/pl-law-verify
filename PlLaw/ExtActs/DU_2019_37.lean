import PlLaw.Ext

/-! DU/2019/37: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_37
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1989/104" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/604" => .obowiazujacy
  | "DU/2000/985" => .obowiazujacy
  | "DU/2003/507" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/1997/604"⟩, ⟨8, "DU/1989/104"⟩, ⟨11, "DU/1997/604"⟩, ⟨14, "DU/1997/604"⟩, ⟨15, "DU/2011/112"⟩, ⟨16, "DU/2000/985"⟩, ⟨16, "DU/2003/507"⟩, ⟨27, "DU/1964/296"⟩, ⟨52, "DU/1989/104"⟩, ⟨53, "DU/2011/112"⟩, ⟨54, "DU/2000/985"⟩, ⟨97, "DU/1964/296"⟩, ⟨124, "DU/1992/86"⟩, ⟨125, "DU/2003/873"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_37
