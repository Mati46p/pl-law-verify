import PlLaw.Ext

/-! DU/2013/1623: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_1623
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/138" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2008/1027" => .uchylony
  | "DU/2011/1599" => .uchylony
  | "DU/2013/1355" => .obowiazujacy
  | "DU/2013/1403" => .uchylony
  | "DU/2013/1442" => .uchylony
  | "DU/2013/1456" => .uchylony
  | "DU/2013/427" => .uchylony
  | "DU/2013/666" => .uchylony
  | "DU/2013/667" => .uchylony
  | "DU/2013/674" => .uchylony
  | "DU/2013/675" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1991/24"⟩, ⟨2, "DU/2013/675"⟩, ⟨2, "DU/2013/1355"⟩, ⟨2, "DU/1994/36"⟩, ⟨3, "DU/2013/675"⟩, ⟨3, "DU/1994/214"⟩, ⟨4, "DU/1998/887"⟩, ⟨7, "DU/2001/1070"⟩, ⟨8, "DU/2003/2255"⟩, ⟨16, "DU/2004/2135"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2011/1599"⟩, ⟨0, "DU/1985/138"⟩, ⟨1, "DU/2013/1403"⟩, ⟨2, "DU/2013/666"⟩, ⟨3, "DU/2013/667"⟩, ⟨4, "DU/2013/1442"⟩, ⟨7, "DU/2013/427"⟩, ⟨8, "DU/2013/1456"⟩, ⟨11, "DU/2013/674"⟩, ⟨11, "DU/2004/1001"⟩, ⟨16, "DU/2008/1027"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_1623
