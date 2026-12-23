import PlLaw.Ext

/-! DU/2008/416: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_416
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/85" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/2000/1118" => .obowiazujacy
  | "DU/2003/1175" => .uchylony
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/2572" => .uchylony
  | "DU/2004/532" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2005/788" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2006/1694" => .uchylony
  | "DU/2006/1695" => .uchylony
  | "DU/2006/1828" => .obowiazujacy
  | "DU/2006/992" => .uchylony
  | "DU/2006/993" => .uchylony
  | "DU/2007/1095" => .uchylony
  | "DU/2007/1170" => .obowiazujacy
  | "DU/2007/125" => .obowiazujacy
  | "DU/2007/1280" => .obowiazujacy
  | "DU/2007/818" => .obowiazujacy
  | "DU/2008/291" => .uchylony
  | "DU/2008/411" => .obowiazujacy
  | "DU/2008/415" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2007/818"⟩, ⟨0, "DU/2003/1176"⟩, ⟨39, "DU/2006/1043"⟩, ⟨39, "DU/2007/125"⟩, ⟨46, "DU/2008/411"⟩, ⟨46, "DU/1991/24"⟩, ⟨47, "DU/1991/425"⟩, ⟨48, "DU/2005/788"⟩, ⟨48, "DU/2006/1828"⟩, ⟨48, "DU/2007/818"⟩, ⟨48, "DU/2000/1118"⟩, ⟨49, "DU/2007/818"⟩, ⟨49, "DU/2007/1170"⟩, ⟨65, "DU/2003/1268"⟩, ⟨66, "DU/2003/2255"⟩, ⟨67, "DU/2004/593"⟩, ⟨91, "DU/2007/1280"⟩, ⟨92, "DU/2004/2135"⟩, ⟨112, "DU/2004/593"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2006/1695"⟩, ⟨39, "DU/2006/993"⟩, ⟨39, "DU/1974/85"⟩, ⟨46, "DU/2008/291"⟩, ⟨47, "DU/2004/2572"⟩, ⟨48, "DU/2004/532"⟩, ⟨49, "DU/2006/1694"⟩, ⟨49, "DU/2003/1175"⟩, ⟨66, "DU/2006/992"⟩, ⟨81, "DU/2008/415"⟩, ⟨81, "DU/2004/1001"⟩, ⟨91, "DU/2007/1095"⟩, ⟨91, "DU/2004/1807"⟩, ⟨97, "DU/2005/1365"⟩, ⟨109, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_416
