import PlLaw.Ext

/-! DU/1991/493: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_493
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1968/64" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1984/129" => .uchylony
  | "DU/1984/304" => .uchylony
  | "DU/1990/464" => .uchylony
  | "DU/1991/234" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1997/24" => .obowiazujacy
  | "DU/1997/539" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/504" => .obowiazujacy
  | "DU/2019/1696" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨16, "DU/2019/1696"⟩, ⟨69, "DU/2019/1696"⟩, ⟨104, "DU/1994/414"⟩, ⟨108, "DU/2009/1240"⟩, ⟨135, "DU/2019/2019"⟩, ⟨138, "DU/2009/1240"⟩, ⟨158, "DU/1974/141"⟩, ⟨161, "DU/2019/2019"⟩, ⟨191, "DU/1991/234"⟩, ⟨201, "DU/1974/141"⟩, ⟨282, "DU/1974/141"⟩, ⟨293, "DU/1974/141"⟩, ⟨295, "DU/1974/141"⟩, ⟨301, "DU/2009/1240"⟩, ⟨315, "DU/2004/1291"⟩, ⟨329, "DU/2019/2019"⟩, ⟨338, "DU/1994/83"⟩, ⟨340, "DU/2000/306"⟩, ⟨390, "DU/2019/1696"⟩, ⟨396, "DU/2009/504"⟩, ⟨406, "DU/2019/2019"⟩, ⟨415, "DU/2003/1568"⟩, ⟨415, "DU/1997/539"⟩, ⟨415, "DU/1997/24"⟩, ⟨421, "DU/1997/741"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨421, "DU/1990/464"⟩, ⟨424, "DU/1968/64"⟩, ⟨425, "DU/1984/129"⟩, ⟨426, "DU/1984/304"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_493
