import PlLaw.Ext

/-! DU/1997/43: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_43
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/1990/95"⟩, ⟨3, "DU/1998/578"⟩, ⟨3, "DU/1998/576"⟩, ⟨6, "DU/2004/2135"⟩, ⟨6, "DU/2009/1240"⟩, ⟨7, "DU/2009/100"⟩, ⟨8, "DU/2019/2019"⟩, ⟨9, "DU/2003/873"⟩, ⟨10, "DU/2011/13"⟩, ⟨11, "DU/2016/1920"⟩, ⟨20, "DU/2009/1240"⟩, ⟨21, "DU/2009/1240"⟩, ⟨41, "DU/2016/2259"⟩, ⟨43, "DU/2016/2259"⟩, ⟨44, "DU/2016/2259"⟩, ⟨52, "DU/1996/561"⟩, ⟨53, "DU/1997/679"⟩, ⟨56, "DU/1964/93"⟩, ⟨57, "DU/2016/2259"⟩, ⟨86, "DU/1974/141"⟩, ⟨93, "DU/1996/561"⟩, ⟨96, "DU/2009/100"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_43
