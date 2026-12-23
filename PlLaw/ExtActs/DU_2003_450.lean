import PlLaw.Ext

/-! DU/2003/450: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_450
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1949/297" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1988/324" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1997/369" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/577" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1999/752" => .uchylony
  | "DU/1999/928" => .uchylony
  | "DU/2001/1350" => .uchylony
  | "DU/2001/1408" => .uchylony
  | "DU/2001/1438" => .obowiazujacy
  | "DU/2001/1790" => .obowiazujacy
  | "DU/2001/320" => .obowiazujacy
  | "DU/2001/634" => .uchylony
  | "DU/2001/872" => .uchylony
  | "DU/2002/1145" => .obowiazujacy
  | "DU/2002/1362" => .uchylony
  | "DU/2002/976" => .obowiazujacy
  | "DU/2003/148" => .uchylony
  | "DU/2003/391" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/320"⟩, ⟨0, "DU/2001/1438"⟩, ⟨0, "DU/2002/976"⟩, ⟨113, "DU/1990/198"⟩, ⟨113, "DU/1998/668"⟩, ⟨115, "DU/1997/943"⟩, ⟨119, "DU/2002/1145"⟩, ⟨122, "DU/2001/1438"⟩, ⟨122, "DU/2001/1790"⟩, ⟨122, "DU/2002/976"⟩, ⟨138, "DU/1960/168"⟩, ⟨163, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1999/752"⟩, ⟨0, "DU/2001/1350"⟩, ⟨0, "DU/1997/369"⟩, ⟨113, "DU/1949/297"⟩, ⟨113, "DU/1988/324"⟩, ⟨114, "DU/1994/2"⟩, ⟨115, "DU/1999/928"⟩, ⟨118, "DU/2001/872"⟩, ⟨118, "DU/1998/577"⟩, ⟨119, "DU/2001/634"⟩, ⟨119, "DU/2001/1408"⟩, ⟨119, "DU/2002/1362"⟩, ⟨167, "DU/2003/148"⟩, ⟨167, "DU/2003/391"⟩, ⟨167, "DU/1998/1014"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_450
