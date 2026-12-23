import PlLaw.Ext

/-! DU/2009/308: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_308
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1936/282" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/871" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/1997/939"⟩, ⟨3, "DU/2012/855"⟩, ⟨4, "DU/2004/1546"⟩, ⟨5, "DU/2005/1538"⟩, ⟨6, "DU/2015/1844"⟩, ⟨7, "DU/1997/934"⟩, ⟨8, "DU/2016/996"⟩, ⟨19, "DU/1964/93"⟩, ⟨19, "DU/1936/282"⟩, ⟨19, "DU/1996/703"⟩, ⟨19, "DU/2004/871"⟩, ⟨22, "DU/1997/938"⟩, ⟨27, "DU/1997/939"⟩, ⟨28, "DU/2012/855"⟩, ⟨29, "DU/2012/855"⟩, ⟨30, "DU/1997/939"⟩, ⟨36, "DU/1982/147"⟩, ⟨36, "DU/1996/703"⟩, ⟨40, "DU/1997/938"⟩, ⟨44, "DU/1997/938"⟩, ⟨45, "DU/1997/938"⟩, ⟨51, "DU/1997/484"⟩, ⟨68, "DU/2009/1240"⟩, ⟨70, "DU/2009/1240"⟩, ⟨99, "DU/2016/996"⟩, ⟨102, "DU/2004/871"⟩, ⟨102, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_308
