import PlLaw.Ext

/-! DU/2007/1280: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_1280
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/2000/1071" => .uchylony
  | "DU/2000/1118" => .obowiazujacy
  | "DU/2002/1440" => .uchylony
  | "DU/2002/1823" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2004/1808" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/2572" => .uchylony
  | "DU/2004/532" => .uchylony
  | "DU/2005/1365" => .uchylony
  | "DU/2005/788" => .obowiazujacy
  | "DU/2006/1828" => .obowiazujacy
  | "DU/2007/1095" => .uchylony
  | "DU/2007/818" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/2005/788"⟩, ⟨8, "DU/2006/1828"⟩, ⟨8, "DU/2007/818"⟩, ⟨8, "DU/2000/1118"⟩, ⟨14, "DU/1960/168"⟩, ⟨26, "DU/1991/425"⟩, ⟨27, "DU/2004/2135"⟩, ⟨28, "DU/1992/254"⟩, ⟨36, "DU/2004/2135"⟩, ⟨41, "DU/1960/168"⟩, ⟨145, "DU/1991/425"⟩, ⟨146, "DU/1992/254"⟩, ⟨149, "DU/2004/2135"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨8, "DU/2004/532"⟩, ⟨14, "DU/2000/1071"⟩, ⟨15, "DU/2002/1823"⟩, ⟨15, "DU/2004/1808"⟩, ⟨23, "DU/2004/1001"⟩, ⟨24, "DU/2007/1095"⟩, ⟨24, "DU/2004/1807"⟩, ⟨25, "DU/2005/1365"⟩, ⟨26, "DU/2004/2572"⟩, ⟨28, "DU/2002/1440"⟩, ⟨144, "DU/2002/1823"⟩, ⟨144, "DU/2004/1808"⟩, ⟨145, "DU/2004/2572"⟩, ⟨146, "DU/2002/1440"⟩, ⟨147, "DU/2004/1001"⟩, ⟨148, "DU/2007/1095"⟩, ⟨148, "DU/2004/1807"⟩, ⟨152, "DU/2005/1365"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_1280
