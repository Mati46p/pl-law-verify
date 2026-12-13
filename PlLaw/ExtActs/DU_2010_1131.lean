import PlLaw.Ext

/-! DU/2010/1131: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_1131
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/85" => .uchylony
  | "DU/1983/173" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/1071" => .uchylony
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1450" => .uchylony
  | "DU/2002/1823" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2005/60" => .uchylony
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2006/673" => .uchylony
  | "DU/2006/993" => .uchylony
  | "DU/2008/1027" => .uchylony
  | "DU/2008/848" => .uchylony
  | "DU/2008/92" => .uchylony
  | "DU/2009/1227" => .uchylony
  | "DU/2010/153" => .uchylony
  | "DU/2010/903" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨22, "DU/2005/565"⟩, ⟨81, "DU/2004/2135"⟩, ⟨152, "DU/2005/565"⟩, ⟨173, "DU/2005/565"⟩, ⟨177, "DU/1997/776"⟩, ⟨208, "DU/2005/565"⟩, ⟨213, "DU/2005/565"⟩, ⟨217, "DU/2005/565"⟩, ⟨274, "DU/2005/565"⟩, ⟨285, "DU/2005/565"⟩, ⟨377, "DU/1983/173"⟩, ⟨389, "DU/2005/565"⟩, ⟨390, "DU/2005/565"⟩, ⟨391, "DU/2005/565"⟩, ⟨453, "DU/2005/565"⟩, ⟨466, "DU/2005/565"⟩, ⟨480, "DU/2010/224"⟩, ⟨480, "DU/2010/903"⟩, ⟨480, "DU/1998/1118"⟩, ⟨491, "DU/2001/1148"⟩, ⟨493, "DU/1960/168"⟩, ⟨520, "DU/1997/926"⟩, ⟨521, "DU/2001/1189"⟩, ⟨522, "DU/2005/565"⟩, ⟨523, "DU/2006/1635"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨34, "DU/2001/1450"⟩, ⟨80, "DU/2001/1450"⟩, ⟨81, "DU/2008/1027"⟩, ⟨91, "DU/2001/1450"⟩, ⟨137, "DU/2001/1450"⟩, ⟨177, "DU/2008/92"⟩, ⟨267, "DU/2006/993"⟩, ⟨267, "DU/1974/85"⟩, ⟨377, "DU/2006/673"⟩, ⟨480, "DU/2009/1227"⟩, ⟨491, "DU/2008/848"⟩, ⟨493, "DU/2000/1071"⟩, ⟨499, "DU/2006/993"⟩, ⟨499, "DU/1974/85"⟩, ⟨519, "DU/2002/1823"⟩, ⟨520, "DU/2005/60"⟩, ⟨521, "DU/2010/153"⟩, ⟨527, "DU/1974/85"⟩, ⟨528, "DU/1974/85"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_1131
