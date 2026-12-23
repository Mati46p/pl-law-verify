import PlLaw.Ext

/-! DU/2021/464: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_464
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/62" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1403" => .uchylony
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2015/1274" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2015/1274"⟩, ⟨11, "DU/1982/214"⟩, ⟨13, "DU/1974/141"⟩, ⟨14, "DU/2015/1274"⟩, ⟨20, "DU/1974/141"⟩, ⟨23, "DU/2006/1592"⟩, ⟨40, "DU/2008/1505"⟩, ⟨47, "DU/2019/1622"⟩, ⟨50, "DU/2015/1274"⟩, ⟨56, "DU/2008/1505"⟩, ⟨57, "DU/2010/1228"⟩, ⟨93, "DU/2008/1505"⟩, ⟨112, "DU/1974/141"⟩, ⟨148, "DU/1974/141"⟩, ⟨151, "DU/2008/1505"⟩, ⟨152, "DU/1974/141"⟩, ⟨160, "DU/1974/141"⟩, ⟨163, "DU/2008/1505"⟩, ⟨166, "DU/1974/141"⟩, ⟨196, "DU/2022/655"⟩, ⟨196, "DU/2006/710"⟩, ⟨264, "DU/2000/580"⟩, ⟨281, "DU/2001/1353"⟩, ⟨281, "DU/2018/138"⟩, ⟨317, "DU/2010/1228"⟩, ⟨336, "DU/2008/1505"⟩, ⟨346, "DU/2008/1505"⟩, ⟨376, "DU/2008/1505"⟩, ⟨377, "DU/2008/1505"⟩, ⟨378, "DU/1996/492"⟩, ⟨378, "DU/2008/1505"⟩, ⟨379, "DU/2008/1505"⟩, ⟨384, "DU/2008/1505"⟩, ⟨387, "DU/2008/1505"⟩, ⟨395, "DU/2008/1505"⟩, ⟨396, "DU/2008/1505"⟩, ⟨418, "DU/1974/141"⟩, ⟨433, "DU/1974/141"⟩, ⟨437, "DU/1974/141"⟩, ⟨507, "DU/1959/62"⟩, ⟨513, "DU/1974/141"⟩, ⟨532, "DU/2008/1505"⟩, ⟨606, "DU/1998/1016"⟩, ⟨609, "DU/1998/1016"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨610, "DU/2001/1403"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_464
