import PlLaw.Ext

/-! DU/2006/1592: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1592
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/101" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1984/24" => .obowiazujacy
  | "DU/1997/443" => .uchylony
  | "DU/1998/1016" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/2104" => .uchylony
  | "DU/2006/1217" => .uchylony
  | "DU/2011/112" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2021/464" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨22, "DU/1998/1016"⟩, ⟨32, "DU/1981/101"⟩, ⟨35, "DU/2011/112"⟩, ⟨43, "DU/1982/214"⟩, ⟨44, "DU/2021/464"⟩, ⟨45, "DU/2021/464"⟩, ⟨46, "DU/2021/464"⟩, ⟨47, "DU/1974/141"⟩, ⟨48, "DU/1982/214"⟩, ⟨58, "DU/2018/1668"⟩, ⟨75, "DU/2004/2135"⟩, ⟨110, "DU/2016/1947"⟩, ⟨139, "DU/1998/1016"⟩, ⟨146, "DU/1998/1016"⟩, ⟨182, "DU/2018/1668"⟩, ⟨190, "DU/1984/24"⟩, ⟨279, "DU/1998/1016"⟩, ⟨309, "DU/2011/112"⟩, ⟨329, "DU/2011/112"⟩, ⟨365, "DU/1998/1016"⟩, ⟨382, "DU/2012/1529"⟩, ⟨383, "DU/1960/168"⟩, ⟨393, "DU/1960/168"⟩, ⟨397, "DU/2002/1270"⟩, ⟨445, "DU/2001/1070"⟩, ⟨459, "DU/1974/141"⟩, ⟨465, "DU/1982/214"⟩, ⟨466, "DU/2003/844"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨70, "DU/2006/1217"⟩, ⟨103, "DU/2005/2104"⟩, ⟨490, "DU/1997/443"⟩, ⟨501, "DU/1997/443"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1592
