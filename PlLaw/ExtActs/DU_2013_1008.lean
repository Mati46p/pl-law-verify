import PlLaw.Ext

/-! DU/2013/1008: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_1008
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/2001/1229" => .uchylony
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2006/857" => .uchylony
  | "DU/2008/150" => .uchylony
  | "DU/2008/865" => .obowiazujacy
  | "DU/2009/1380" => .uchylony
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2012/1068" => .obowiazujacy
  | "DU/2012/145" => .uchylony
  | "DU/2012/908" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2013/852" => .obowiazujacy
  | "DU/2013/888" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨30, "DU/2011/981"⟩, ⟨195, "DU/2001/43"⟩, ⟨196, "DU/2011/1368"⟩, ⟨196, "DU/2012/1068"⟩, ⟨196, "DU/2013/852"⟩, ⟨276, "DU/2010/353"⟩, ⟨276, "DU/2012/908"⟩, ⟨276, "DU/1991/351"⟩, ⟨276, "DU/1974/141"⟩, ⟨581, "DU/2008/865"⟩, ⟨650, "DU/2008/865"⟩, ⟨651, "DU/2001/627"⟩, ⟨668, "DU/2013/21"⟩, ⟨668, "DU/2013/888"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨195, "DU/2006/857"⟩, ⟨276, "DU/2009/1380"⟩, ⟨276, "DU/1998/94"⟩, ⟨649, "DU/2012/145"⟩, ⟨649, "DU/2001/1229"⟩, ⟨651, "DU/2008/150"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_1008
