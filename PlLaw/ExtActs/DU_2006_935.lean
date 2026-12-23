import PlLaw.Ext

/-! DU/2006/935: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_935
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1984/272" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/601" => .uchylony
  | "DU/2001/1085" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/679" => .uchylony
  | "DU/2002/1362" => .uchylony
  | "DU/2002/1433" => .uchylony
  | "DU/2003/1852" => .obowiazujacy
  | "DU/2003/2016" => .uchylony
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1689" => .uchylony
  | "DU/2004/1808" => .uchylony
  | "DU/2004/2531" => .uchylony
  | "DU/2004/257" => .uchylony
  | "DU/2004/386" => .obowiazujacy
  | "DU/2005/1491" => .uchylony
  | "DU/2005/1954" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/711" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/93"⟩, ⟨1, "DU/2006/708"⟩, ⟨1, "DU/2006/711"⟩, ⟨1, "DU/1966/151"⟩, ⟨8, "DU/1974/141"⟩, ⟨20, "DU/1984/272"⟩, ⟨21, "DU/1993/34"⟩, ⟨22, "DU/1994/414"⟩, ⟨23, "DU/2000/1037"⟩, ⟨24, "DU/2001/18"⟩, ⟨29, "DU/2001/1085"⟩, ⟨33, "DU/2003/1852"⟩, ⟨34, "DU/2003/535"⟩, ⟨39, "DU/2004/386"⟩, ⟨42, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/2005/1954"⟩, ⟨8, "DU/1998/94"⟩, ⟨20, "DU/2000/601"⟩, ⟨21, "DU/2004/2531"⟩, ⟨22, "DU/2003/2016"⟩, ⟨24, "DU/2004/1689"⟩, ⟨25, "DU/2001/679"⟩, ⟨30, "DU/2002/1362"⟩, ⟨30, "DU/2004/257"⟩, ⟨30, "DU/2004/1808"⟩, ⟨33, "DU/2002/1433"⟩, ⟨33, "DU/2004/1808"⟩, ⟨33, "DU/2005/1491"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_935
