import PlLaw.Ext

/-! DU/2015/1137: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1137
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2011/432" => .obowiazujacy
  | "DU/2014/101" => .uchylony
  | "DU/2014/1025" => .uchylony
  | "DU/2014/121" => .uchylony
  | "DU/2014/164" => .uchylony
  | "DU/2014/827" => .obowiazujacy
  | "DU/2015/1045" => .obowiazujacy
  | "DU/2015/211" => .obowiazujacy
  | "DU/2015/389" => .uchylony
  | "DU/2015/520" => .uchylony
  | "DU/2015/539" => .obowiazujacy
  | "DU/2015/86" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/296"⟩, ⟨11, "DU/1991/91"⟩, ⟨34, "DU/1964/93"⟩, ⟨35, "DU/2015/211"⟩, ⟨35, "DU/2015/1045"⟩, ⟨35, "DU/1983/207"⟩, ⟨40, "DU/2015/539"⟩, ⟨41, "DU/2015/831"⟩, ⟨41, "DU/1989/163"⟩, ⟨48, "DU/2005/1398"⟩, ⟨49, "DU/2011/432"⟩, ⟨49, "DU/2014/827"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2014/101"⟩, ⟨11, "DU/2014/164"⟩, ⟨34, "DU/2014/121"⟩, ⟨35, "DU/2015/86"⟩, ⟨40, "DU/2015/389"⟩, ⟨41, "DU/2015/520"⟩, ⟨48, "DU/2014/1025"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1137
