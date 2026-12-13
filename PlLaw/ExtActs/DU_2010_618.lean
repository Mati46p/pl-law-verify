import PlLaw.Ext

/-! DU/2010/618: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_618
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/122" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1996/335" => .uchylony
  | "DU/1996/493" => .uchylony
  | "DU/1997/741" => .obowiazujacy
  | "DU/2001/953" => .uchylony
  | "DU/2002/981" => .uchylony
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/2603" => .uchylony
  | "DU/2006/631" => .uchylony
  | "DU/2007/89" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1361" => .uchylony
  | "DU/2009/1484" => .obowiazujacy
  | "DU/2010/146" => .obowiazujacy
  | "DU/2010/615" => .uchylony
  | "DU/2010/619" => .obowiazujacy
  | "DU/2010/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨38, "DU/2009/1240"⟩, ⟨38, "DU/2010/146"⟩, ⟨42, "DU/2009/1240"⟩, ⟨56, "DU/2010/619"⟩, ⟨79, "DU/1974/141"⟩, ⟨95, "DU/2009/1484"⟩, ⟨95, "DU/2003/535"⟩, ⟨104, "DU/1997/741"⟩, ⟨109, "DU/1981/122"⟩, ⟨131, "DU/2009/1240"⟩, ⟨147, "DU/1994/163"⟩, ⟨236, "DU/1974/141"⟩, ⟨281, "DU/1974/141"⟩, ⟨393, "DU/1994/83"⟩, ⟨394, "DU/2010/619"⟩, ⟨414, "DU/1982/214"⟩, ⟨461, "DU/2010/619"⟩, ⟨490, "DU/1964/296"⟩, ⟨510, "DU/1974/141"⟩, ⟨513, "DU/2010/620"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨95, "DU/2009/1361"⟩, ⟨104, "DU/2004/2603"⟩, ⟨108, "DU/1996/493"⟩, ⟨109, "DU/2002/981"⟩, ⟨131, "DU/2010/615"⟩, ⟨147, "DU/1996/335"⟩, ⟨293, "DU/2010/615"⟩, ⟨350, "DU/2007/89"⟩, ⟨350, "DU/1991/408"⟩, ⟨393, "DU/2006/631"⟩, ⟨414, "DU/2001/953"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_618
