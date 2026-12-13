import PlLaw.Ext

/-! DU/1991/131: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_131
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1955/35" => .uchylony
  | "DU/1961/42" => .uchylony
  | "DU/1963/115" => .uchylony
  | "DU/1970/14" => .uchylony
  | "DU/1971/117" => .uchylony
  | "DU/1971/118" => .uchylony
  | "DU/1974/142" => .obowiazujacy
  | "DU/1974/230" => .uchylony
  | "DU/1975/91" => .uchylony
  | "DU/1977/162" => .uchylony
  | "DU/1977/163" => .obowiazujacy
  | "DU/1977/164" => .uchylony
  | "DU/1980/6" => .uchylony
  | "DU/1982/291" => .uchylony
  | "DU/1983/201" => .uchylony
  | "DU/1986/85" => .obowiazujacy
  | "DU/1989/139" => .uchylony
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/233" => .obowiazujacy
  | "DU/1989/323" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/222" => .uchylony
  | "DU/1990/251" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨264, "DU/1977/163"⟩, ⟨282, "DU/1972/312"⟩, ⟨282, "DU/1974/142"⟩, ⟨282, "DU/1989/192"⟩, ⟨282, "DU/1990/251"⟩, ⟨283, "DU/1989/192"⟩, ⟨283, "DU/1990/198"⟩, ⟨284, "DU/1977/163"⟩, ⟨289, "DU/1986/85"⟩, ⟨290, "DU/1989/323"⟩, ⟨291, "DU/1989/233"⟩, ⟨292, "DU/1977/163"⟩, ⟨296, "DU/1989/192"⟩, ⟨298, "DU/1989/192"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨264, "DU/1963/115"⟩, ⟨264, "DU/1970/14"⟩, ⟨282, "DU/1971/118"⟩, ⟨282, "DU/1975/91"⟩, ⟨282, "DU/1982/291"⟩, ⟨283, "DU/1974/230"⟩, ⟨283, "DU/1980/6"⟩, ⟨283, "DU/1983/201"⟩, ⟨283, "DU/1989/139"⟩, ⟨283, "DU/1990/222"⟩, ⟨296, "DU/1955/35"⟩, ⟨296, "DU/1961/42"⟩, ⟨296, "DU/1971/117"⟩, ⟨297, "DU/1977/162"⟩, ⟨298, "DU/1977/164"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_131
