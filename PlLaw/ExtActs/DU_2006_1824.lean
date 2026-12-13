import PlLaw.Ext

/-! DU/2006/1824: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1824
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2002/1440" => .uchylony
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/353" => .uchylony
  | "DU/2005/1314" => .obowiazujacy
  | "DU/2005/728" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/1991/350"⟩, ⟨14, "DU/1991/350"⟩, ⟨16, "DU/1998/1118"⟩, ⟨27, "DU/2003/1268"⟩, ⟨28, "DU/1998/1118"⟩, ⟨49, "DU/2004/2135"⟩, ⟨52, "DU/1992/254"⟩, ⟨53, "DU/2005/728"⟩, ⟨53, "DU/2005/1314"⟩, ⟨63, "DU/1991/350"⟩, ⟨64, "DU/1992/254"⟩, ⟨65, "DU/2004/2135"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨8, "DU/2000/176"⟩, ⟨16, "DU/2004/353"⟩, ⟨52, "DU/2002/1440"⟩, ⟨63, "DU/2000/176"⟩, ⟨64, "DU/2002/1440"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1824
