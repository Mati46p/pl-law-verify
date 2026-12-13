import PlLaw.Ext

/-! DU/2011/113: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_113
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/398" => .uchylony
  | "DU/1990/95" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/1998/602" => .uchylony
  | "DU/2000/985" => .obowiazujacy
  | "DU/2001/1590" => .uchylony
  | "DU/2001/1591" => .uchylony
  | "DU/2001/1592" => .uchylony
  | "DU/2001/499" => .uchylony
  | "DU/2002/361" => .obowiazujacy
  | "DU/2002/984" => .uchylony
  | "DU/2003/507" => .obowiazujacy
  | "DU/2004/219" => .uchylony
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2007/1360" => .uchylony
  | "DU/2007/162" => .obowiazujacy
  | "DU/2007/425" => .uchylony
  | "DU/2007/766" => .obowiazujacy
  | "DU/2008/1056" => .obowiazujacy
  | "DU/2009/1547" => .obowiazujacy
  | "DU/2009/999" => .obowiazujacy
  | "DU/2010/1190" => .uchylony
  | "DU/2010/1191" => .uchylony
  | "DU/2010/1327" => .uchylony
  | "DU/2010/1385" => .obowiazujacy
  | "DU/2010/337" => .obowiazujacy
  | "DU/2010/467" => .uchylony
  | "DU/2011/112" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/112"⟩, ⟨1, "DU/1990/95"⟩, ⟨10, "DU/1998/576"⟩, ⟨17, "DU/1998/578"⟩, ⟨24, "DU/2000/985"⟩, ⟨25, "DU/2002/361"⟩, ⟨26, "DU/2003/507"⟩, ⟨29, "DU/2011/112"⟩, ⟨32, "DU/2006/1592"⟩, ⟨33, "DU/2010/337"⟩, ⟨35, "DU/2010/1385"⟩, ⟨37, "DU/2008/1056"⟩, ⟨37, "DU/2009/999"⟩, ⟨37, "DU/2010/1385"⟩, ⟨39, "DU/2006/1592"⟩, ⟨39, "DU/2007/162"⟩, ⟨39, "DU/2007/766"⟩, ⟨39, "DU/2009/999"⟩, ⟨39, "DU/2009/1547"⟩, ⟨39, "DU/2010/1385"⟩, ⟨41, "DU/2010/1385"⟩, ⟨43, "DU/2008/1056"⟩, ⟨43, "DU/2009/999"⟩, ⟨43, "DU/2010/1385"⟩, ⟨45, "DU/2006/1592"⟩, ⟨45, "DU/2007/162"⟩, ⟨45, "DU/2007/766"⟩, ⟨45, "DU/2009/999"⟩, ⟨45, "DU/2009/1547"⟩, ⟨45, "DU/2010/1385"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/2001/1591"⟩, ⟨10, "DU/2001/1590"⟩, ⟨17, "DU/2001/1592"⟩, ⟨32, "DU/2007/425"⟩, ⟨35, "DU/2010/467"⟩, ⟨35, "DU/2010/1327"⟩, ⟨35, "DU/1990/398"⟩, ⟨36, "DU/2010/1190"⟩, ⟨36, "DU/1998/602"⟩, ⟨37, "DU/2007/1360"⟩, ⟨37, "DU/2001/499"⟩, ⟨38, "DU/2010/1191"⟩, ⟨38, "DU/2002/984"⟩, ⟨39, "DU/2004/219"⟩, ⟨41, "DU/2010/467"⟩, ⟨41, "DU/2010/1327"⟩, ⟨41, "DU/1990/398"⟩, ⟨42, "DU/2010/1190"⟩, ⟨42, "DU/1998/602"⟩, ⟨43, "DU/2007/1360"⟩, ⟨43, "DU/2001/499"⟩, ⟨44, "DU/2010/1191"⟩, ⟨44, "DU/2002/984"⟩, ⟨45, "DU/2004/219"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_113
