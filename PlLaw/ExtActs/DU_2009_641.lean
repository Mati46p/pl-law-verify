import PlLaw.Ext

/-! DU/2009/641: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_641
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/408" => .uchylony
  | "DU/1994/535" => .obowiazujacy
  | "DU/1996/410" => .uchylony
  | "DU/1997/152" => .obowiazujacy
  | "DU/2001/1083" => .uchylony
  | "DU/2001/602" => .uchylony
  | "DU/2004/1529" => .uchylony
  | "DU/2005/1015" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2006/790" => .obowiazujacy
  | "DU/2007/89" => .uchylony
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2008/857" => .uchylony
  | "DU/2009/120" => .obowiazujacy
  | "DU/2009/323" => .obowiazujacy
  | "DU/2009/33" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2009/418" => .uchylony
  | "DU/2009/419" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/2009/417"⟩, ⟨3, "DU/2009/419"⟩, ⟨18, "DU/1994/535"⟩, ⟨25, "DU/2009/33"⟩, ⟨25, "DU/2009/120"⟩, ⟨25, "DU/2009/323"⟩, ⟨25, "DU/1997/152"⟩, ⟨46, "DU/2005/1015"⟩, ⟨46, "DU/2006/790"⟩, ⟨50, "DU/2005/1398"⟩, ⟨51, "DU/2009/417"⟩, ⟨63, "DU/2009/419"⟩, ⟨64, "DU/2008/1570"⟩, ⟨76, "DU/2009/417"⟩, ⟨86, "DU/2009/419"⟩, ⟨87, "DU/2009/417"⟩, ⟨90, "DU/1997/152"⟩, ⟨92, "DU/2009/417"⟩, ⟨94, "DU/2009/419"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/2009/418"⟩, ⟨4, "DU/2007/89"⟩, ⟨4, "DU/1991/408"⟩, ⟨19, "DU/2001/602"⟩, ⟨19, "DU/1996/410"⟩, ⟨25, "DU/2008/857"⟩, ⟨46, "DU/2004/1529"⟩, ⟨46, "DU/2001/1083"⟩, ⟨62, "DU/2009/418"⟩, ⟨79, "DU/2009/418"⟩, ⟨80, "DU/2009/418"⟩, ⟨82, "DU/2009/418"⟩, ⟨83, "DU/2009/418"⟩, ⟨84, "DU/2009/418"⟩, ⟨85, "DU/2009/418"⟩, ⟨88, "DU/1991/408"⟩, ⟨89, "DU/1996/410"⟩, ⟨91, "DU/1991/408"⟩, ⟨93, "DU/2009/418"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_641
