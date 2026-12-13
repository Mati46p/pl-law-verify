import PlLaw.Ext

/-! DU/2006/651: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_651
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/210" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/2000/654" => .uchylony
  | "DU/2003/1143" => .obowiazujacy
  | "DU/2003/1848" => .uchylony
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2005/1024" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2005/1024"⟩, ⟨2, "DU/1982/210"⟩, ⟨8, "DU/2003/873"⟩, ⟨12, "DU/2003/1143"⟩, ⟨13, "DU/1997/776"⟩, ⟨21, "DU/1982/210"⟩, ⟨34, "DU/2003/873"⟩, ⟨42, "DU/1982/210"⟩, ⟨46, "DU/2003/1143"⟩, ⟨48, "DU/1997/557"⟩, ⟨50, "DU/2003/873"⟩, ⟨53, "DU/2004/1291"⟩, ⟨61, "DU/1982/210"⟩, ⟨68, "DU/2005/1024"⟩, ⟨68, "DU/1982/210"⟩, ⟨74, "DU/1992/86"⟩, ⟨75, "DU/1997/776"⟩, ⟨76, "DU/2003/873"⟩, ⟨77, "DU/2003/1143"⟩, ⟨80, "DU/1982/210"⟩, ⟨83, "DU/1982/210"⟩, ⟨92, "DU/1982/210"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/2003/1848"⟩, ⟨2, "DU/2004/1001"⟩, ⟨11, "DU/2004/1001"⟩, ⟨33, "DU/2004/1807"⟩, ⟨68, "DU/2003/1848"⟩, ⟨68, "DU/2004/1001"⟩, ⟨74, "DU/2000/654"⟩, ⟨78, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_651
