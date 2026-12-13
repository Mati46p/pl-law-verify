import PlLaw.Ext

/-! DU/2008/1656: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_1656
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/24" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1996/335" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/353" => .uchylony
  | "DU/2005/1397" => .obowiazujacy
  | "DU/2005/60" => .uchylony
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2006/696" => .uchylony
  | "DU/2007/1369" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2007/74" => .uchylony
  | "DU/2007/984" => .obowiazujacy
  | "DU/2008/1370" => .obowiazujacy
  | "DU/2008/291" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/1998/1118"⟩, ⟨11, "DU/1998/887"⟩, ⟨12, "DU/1998/887"⟩, ⟨13, "DU/1998/887"⟩, ⟨47, "DU/2002/1112"⟩, ⟨123, "DU/1998/887"⟩, ⟨164, "DU/2004/1546"⟩, ⟨208, "DU/1997/926"⟩, ⟨248, "DU/1991/24"⟩, ⟨249, "DU/1994/163"⟩, ⟨252, "DU/1998/887"⟩, ⟨264, "DU/1998/1118"⟩, ⟨271, "DU/2005/1397"⟩, ⟨271, "DU/2007/1369"⟩, ⟨272, "DU/2007/589"⟩, ⟨287, "DU/2006/1658"⟩, ⟨287, "DU/2007/984"⟩, ⟨287, "DU/2008/1370"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/2004/353"⟩, ⟨11, "DU/2007/74"⟩, ⟨47, "DU/2006/696"⟩, ⟨208, "DU/2005/60"⟩, ⟨248, "DU/2008/291"⟩, ⟨249, "DU/1996/335"⟩, ⟨252, "DU/2007/74"⟩, ⟨264, "DU/2004/353"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_1656
