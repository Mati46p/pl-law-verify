import PlLaw.Ext

/-! DU/2001/636: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_636
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1993/247" => .uchylony
  | "DU/1993/248" => .uchylony
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/740" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2018/1480" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1123" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨250, "DU/1974/141"⟩, ⟨290, "DU/1964/93"⟩, ⟨306, "DU/2009/1240"⟩, ⟨320, "DU/2018/1668"⟩, ⟨341, "DU/2016/542"⟩, ⟨348, "DU/2006/1658"⟩, ⟨390, "DU/2009/740"⟩, ⟨393, "DU/2016/542"⟩, ⟨398, "DU/2009/740"⟩, ⟨426, "DU/2009/740"⟩, ⟨427, "DU/2009/740"⟩, ⟨432, "DU/2009/740"⟩, ⟨434, "DU/2009/740"⟩, ⟨449, "DU/2009/740"⟩, ⟨508, "DU/2018/646"⟩, ⟨512, "DU/2018/1480"⟩, ⟨525, "DU/2004/535"⟩, ⟨527, "DU/2004/535"⟩, ⟨561, "DU/2019/1123"⟩, ⟨566, "DU/2002/1204"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨575, "DU/1993/247"⟩, ⟨576, "DU/1993/248"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_636
