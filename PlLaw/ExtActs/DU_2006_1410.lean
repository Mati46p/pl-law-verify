import PlLaw.Ext

/-! DU/2006/1410: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1410
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1991/425" => .obowiazujacy
  | "DU/1996/113" => .uchylony
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/1207" => .uchylony
  | "DU/2001/1801" => .obowiazujacy
  | "DU/2001/889" => .uchylony
  | "DU/2001/954" => .uchylony
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1229" => .uchylony
  | "DU/2002/2073" => .uchylony
  | "DU/2002/558" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2003/391" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/2572" => .uchylony
  | "DU/2005/1365" => .uchylony
  | "DU/2005/1943" => .uchylony
  | "DU/2005/2256" => .uchylony
  | "DU/2005/908" => .uchylony
  | "DU/2006/1218" => .uchylony
  | "DU/2006/360" => .obowiazujacy
  | "DU/2006/674" => .uchylony
  | "DU/2006/696" => .uchylony
  | "DU/2006/790" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨21, "DU/1997/553"⟩, ⟨27, "DU/1964/93"⟩, ⟨36, "DU/1991/425"⟩, ⟨41, "DU/1982/19"⟩, ⟨221, "DU/2002/558"⟩, ⟨221, "DU/2002/676"⟩, ⟨221, "DU/2006/360"⟩, ⟨225, "DU/2004/2135"⟩, ⟨253, "DU/1997/602"⟩, ⟨256, "DU/2002/1112"⟩, ⟨276, "DU/1991/351"⟩, ⟨293, "DU/2004/2135"⟩, ⟨295, "DU/2004/2135"⟩, ⟨316, "DU/2004/2135"⟩, ⟨326, "DU/1991/351"⟩, ⟨333, "DU/2006/790"⟩, ⟨333, "DU/1997/152"⟩, ⟨334, "DU/1997/602"⟩, ⟨337, "DU/2002/558"⟩, ⟨337, "DU/2002/676"⟩, ⟨337, "DU/2006/360"⟩, ⟨338, "DU/2004/2135"⟩, ⟨380, "DU/2003/920"⟩, ⟨380, "DU/2004/2135"⟩, ⟨382, "DU/2001/1801"⟩, ⟨382, "DU/2003/1152"⟩, ⟨382, "DU/2004/2135"⟩, ⟨383, "DU/2003/920"⟩, ⟨383, "DU/2004/2135"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨36, "DU/2004/2572"⟩, ⟨41, "DU/2006/674"⟩, ⟨41, "DU/2006/1218"⟩, ⟨54, "DU/2001/954"⟩, ⟨95, "DU/2001/889"⟩, ⟨95, "DU/1996/113"⟩, ⟨127, "DU/1991/408"⟩, ⟨231, "DU/1991/408"⟩, ⟨253, "DU/2005/908"⟩, ⟨256, "DU/2006/696"⟩, ⟨276, "DU/2002/1229"⟩, ⟨326, "DU/2002/1229"⟩, ⟨327, "DU/1991/408"⟩, ⟨333, "DU/2005/1943"⟩, ⟨334, "DU/2005/908"⟩, ⟨361, "DU/2001/1207"⟩, ⟨379, "DU/2001/1207"⟩, ⟨380, "DU/2002/2073"⟩, ⟨382, "DU/2001/1207"⟩, ⟨382, "DU/2002/2073"⟩, ⟨382, "DU/2003/391"⟩, ⟨382, "DU/2005/1365"⟩, ⟨382, "DU/2005/2256"⟩, ⟨383, "DU/2002/2073"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1410
