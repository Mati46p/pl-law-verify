import PlLaw.Ext

/-! DU/2007/136: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_136
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/60" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/792" => .obowiazujacy
  | "DU/1996/493" => .uchylony
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2002/1397" => .uchylony
  | "DU/2003/1689" => .uchylony
  | "DU/2003/721" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/2571" => .uchylony
  | "DU/2005/2251" => .obowiazujacy
  | "DU/2006/1163" => .uchylony
  | "DU/2006/1217" => .uchylony
  | "DU/2006/1353" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2007/115" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1985/60"⟩, ⟨15, "DU/1996/561"⟩, ⟨16, "DU/2000/1037"⟩, ⟨17, "DU/2000/1037"⟩, ⟨21, "DU/1985/60"⟩, ⟨22, "DU/1985/60"⟩, ⟨27, "DU/1994/627"⟩, ⟨34, "DU/1994/627"⟩, ⟨35, "DU/1995/792"⟩, ⟨35, "DU/2006/1353"⟩, ⟨36, "DU/2006/1658"⟩, ⟨65, "DU/1994/627"⟩, ⟨71, "DU/1997/484"⟩, ⟨75, "DU/1994/627"⟩, ⟨86, "DU/1985/60"⟩, ⟨102, "DU/1994/627"⟩, ⟨121, "DU/2003/721"⟩, ⟨122, "DU/2005/2251"⟩, ⟨125, "DU/1994/627"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/2007/115"⟩, ⟨11, "DU/1996/493"⟩, ⟨15, "DU/2002/1397"⟩, ⟨27, "DU/2004/2571"⟩, ⟨36, "DU/2006/1163"⟩, ⟨36, "DU/2006/1217"⟩, ⟨36, "DU/2004/177"⟩, ⟨71, "DU/2003/1689"⟩, ⟨79, "DU/2004/177"⟩, ⟨86, "DU/2007/115"⟩, ⟨102, "DU/2004/2571"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_136
