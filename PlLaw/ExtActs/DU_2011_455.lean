import PlLaw.Ext

/-! DU/2011/455: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_455
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1998/685" => .uchylony
  | "DU/1999/999" => .obowiazujacy
  | "DU/2002/1440" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/595" => .uchylony
  | "DU/2004/1206" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2007/425" => .uchylony
  | "DU/2008/857" => .uchylony
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/154" => .uchylony
  | "DU/2010/1578" => .obowiazujacy
  | "DU/2010/1726" => .obowiazujacy
  | "DU/2010/307" => .uchylony
  | "DU/2010/615" => .uchylony
  | "DU/2010/616" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2010/620" => .obowiazujacy
  | "DU/2011/224" => .uchylony
  | "DU/2011/273" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨285, "DU/2010/620"⟩, ⟨285, "DU/2010/1228"⟩, ⟨333, "DU/1991/350"⟩, ⟨334, "DU/1992/254"⟩, ⟨343, "DU/1997/152"⟩, ⟨359, "DU/1999/999"⟩, ⟨360, "DU/2010/1228"⟩, ⟨360, "DU/2010/1578"⟩, ⟨360, "DU/2011/273"⟩, ⟨360, "DU/2002/676"⟩, ⟨361, "DU/2004/1206"⟩, ⟨364, "DU/2006/708"⟩, ⟨365, "DU/2006/709"⟩, ⟨366, "DU/2006/1592"⟩, ⟨373, "DU/2010/616"⟩, ⟨373, "DU/2010/1726"⟩, ⟨376, "DU/2010/619"⟩, ⟨416, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2005/1365"⟩, ⟨285, "DU/2003/595"⟩, ⟨285, "DU/2005/1365"⟩, ⟨333, "DU/2010/307"⟩, ⟨334, "DU/2002/1440"⟩, ⟨343, "DU/2008/857"⟩, ⟨344, "DU/1998/685"⟩, ⟨359, "DU/2011/224"⟩, ⟨360, "DU/2010/154"⟩, ⟨366, "DU/2007/425"⟩, ⟨367, "DU/2010/615"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_455
