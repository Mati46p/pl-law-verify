import PlLaw.Ext

/-! DU/2010/1700: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_1700
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1987/123" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/2000/1071" => .uchylony
  | "DU/2001/147" => .uchylony
  | "DU/2003/199" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2008/1507" => .obowiazujacy
  | "DU/2008/415" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1585" => .uchylony
  | "DU/2010/1407" => .uchylony
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2010/1475" => .obowiazujacy
  | "DU/2010/1578" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/1974/141"⟩, ⟨53, "DU/1964/93"⟩, ⟨55, "DU/1964/296"⟩, ⟨88, "DU/2009/1240"⟩, ⟨99, "DU/1960/168"⟩, ⟨104, "DU/1974/141"⟩, ⟨105, "DU/1987/123"⟩, ⟨114, "DU/2010/1427"⟩, ⟨114, "DU/2010/1475"⟩, ⟨114, "DU/2010/1578"⟩, ⟨114, "DU/1997/776"⟩, ⟨115, "DU/1998/887"⟩, ⟨119, "DU/2008/1507"⟩, ⟨120, "DU/1996/492"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨4, "DU/1998/94"⟩, ⟨18, "DU/2008/415"⟩, ⟨18, "DU/2004/1001"⟩, ⟨43, "DU/2004/1001"⟩, ⟨99, "DU/2000/1071"⟩, ⟨104, "DU/1998/94"⟩, ⟨105, "DU/2001/147"⟩, ⟨114, "DU/2010/1407"⟩, ⟨115, "DU/2009/1585"⟩, ⟨116, "DU/2008/415"⟩, ⟨116, "DU/2004/1001"⟩, ⟨120, "DU/2003/199"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_1700
