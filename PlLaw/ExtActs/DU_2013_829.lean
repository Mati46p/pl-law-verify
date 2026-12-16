import PlLaw.Ext

/-! DU/2013/829: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_829
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1997/539" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/884" => .obowiazujacy
  | "DU/1998/1125" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2002/1069" => .obowiazujacy
  | "DU/2002/110" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2003/1750" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2005/1365" => .uchylony
  | "DU/2007/850" => .obowiazujacy
  | "DU/2009/504" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1971/114"⟩, ⟨5, "DU/1982/124"⟩, ⟨61, "DU/1982/145"⟩, ⟨120, "DU/1989/163"⟩, ⟨133, "DU/1990/462"⟩, ⟨136, "DU/1991/91"⟩, ⟨213, "DU/1997/539"⟩, ⟨214, "DU/1997/741"⟩, ⟨278, "DU/1997/740"⟩, ⟨309, "DU/1997/884"⟩, ⟨403, "DU/1998/1125"⟩, ⟨406, "DU/1999/549"⟩, ⟨412, "DU/2001/43"⟩, ⟨416, "DU/2002/110"⟩, ⟨429, "DU/2001/1371"⟩, ⟨438, "DU/2002/1112"⟩, ⟨439, "DU/2002/1069"⟩, ⟨461, "DU/2007/690"⟩, ⟨462, "DU/2007/850"⟩, ⟨472, "DU/2009/504"⟩, ⟨476, "DU/2010/857"⟩, ⟨479, "DU/2011/151"⟩, ⟨488, "DU/2011/814"⟩, ⟨534, "DU/1991/425"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨351, "DU/1997/882"⟩, ⟨442, "DU/2003/1750"⟩, ⟨443, "DU/2004/1001"⟩, ⟨457, "DU/2005/1365"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_829
