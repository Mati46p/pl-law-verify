import PlLaw.Ext

/-! DU/2005/852: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_852
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/117" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/75" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/25" => .uchylony
  | "DU/1998/930" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2002/1674" => .obowiazujacy
  | "DU/2002/371" => .uchylony
  | "DU/2002/87" => .uchylony
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1252" => .obowiazujacy
  | "DU/2004/1264" => .obowiazujacy
  | "DU/2004/1954" => .obowiazujacy
  | "DU/2004/353" => .uchylony
  | "DU/2004/66" => .uchylony
  | "DU/2004/67" => .uchylony
  | "DU/2004/959" => .obowiazujacy
  | "DU/2005/65" => .obowiazujacy
  | "DU/2005/788" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/1998/1118"⟩, ⟨4, "DU/1991/24"⟩, ⟨5, "DU/2004/1252"⟩, ⟨6, "DU/2002/1673"⟩, ⟨7, "DU/2002/1674"⟩, ⟨8, "DU/2003/1268"⟩, ⟨8, "DU/2004/959"⟩, ⟨8, "DU/2004/1252"⟩, ⟨8, "DU/2005/788"⟩, ⟨9, "DU/2004/1264"⟩, ⟨9, "DU/2004/1954"⟩, ⟨9, "DU/2005/65"⟩, ⟨9, "DU/1994/36"⟩, ⟨10, "DU/1994/214"⟩, ⟨11, "DU/1991/75"⟩, ⟨12, "DU/1974/117"⟩, ⟨27, "DU/2003/2255"⟩, ⟨30, "DU/1998/930"⟩, ⟨40, "DU/1991/24"⟩, ⟨41, "DU/1998/1118"⟩, ⟨71, "DU/1998/1118"⟩, ⟨78, "DU/1991/350"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/2004/353"⟩, ⟨4, "DU/1998/25"⟩, ⟨9, "DU/2004/66"⟩, ⟨10, "DU/2004/67"⟩, ⟨11, "DU/2002/371"⟩, ⟨12, "DU/2002/87"⟩, ⟨78, "DU/2000/176"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_852
