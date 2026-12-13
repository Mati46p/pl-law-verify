import PlLaw.Ext

/-! DU/2010/619: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_619
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1996/493" => .uchylony
  | "DU/1997/741" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2001/953" => .uchylony
  | "DU/2003/595" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2603" => .uchylony
  | "DU/2005/1365" => .uchylony
  | "DU/2006/631" => .uchylony
  | "DU/2007/1700" => .uchylony
  | "DU/2008/415" => .uchylony
  | "DU/2009/1227" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/146" => .obowiazujacy
  | "DU/2010/615" => .uchylony
  | "DU/2010/617" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2010/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/2010/617"⟩, ⟨137, "DU/1960/168"⟩, ⟨246, "DU/2010/618"⟩, ⟨332, "DU/2010/617"⟩, ⟨354, "DU/2010/618"⟩, ⟨440, "DU/2010/618"⟩, ⟨441, "DU/2010/618"⟩, ⟨443, "DU/2010/618"⟩, ⟨485, "DU/1991/464"⟩, ⟨489, "DU/1997/741"⟩, ⟨502, "DU/1974/141"⟩, ⟨550, "DU/2009/1240"⟩, ⟨550, "DU/2010/146"⟩, ⟨644, "DU/1982/214"⟩, ⟨676, "DU/2010/224"⟩, ⟨676, "DU/1998/1118"⟩, ⟨679, "DU/1994/83"⟩, ⟨698, "DU/1974/141"⟩, ⟨752, "DU/1964/296"⟩, ⟨771, "DU/2010/620"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨153, "DU/1996/493"⟩, ⟨263, "DU/2010/615"⟩, ⟨268, "DU/1996/493"⟩, ⟨299, "DU/2010/615"⟩, ⟨301, "DU/2010/615"⟩, ⟨302, "DU/2003/595"⟩, ⟨302, "DU/2005/1365"⟩, ⟨305, "DU/2010/615"⟩, ⟨323, "DU/1996/493"⟩, ⟨381, "DU/2010/615"⟩, ⟨485, "DU/2007/1700"⟩, ⟨489, "DU/2004/2603"⟩, ⟨506, "DU/2010/615"⟩, ⟨523, "DU/2010/615"⟩, ⟨550, "DU/2010/615"⟩, ⟨607, "DU/2010/615"⟩, ⟨628, "DU/2010/615"⟩, ⟨636, "DU/2008/415"⟩, ⟨636, "DU/2004/1001"⟩, ⟨644, "DU/2001/953"⟩, ⟨667, "DU/2005/1365"⟩, ⟨676, "DU/2009/1227"⟩, ⟨679, "DU/2006/631"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_619
