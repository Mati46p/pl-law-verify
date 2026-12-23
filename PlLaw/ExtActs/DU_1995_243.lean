import PlLaw.Ext

/-! DU/1995/243: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_243
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2015/881" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2017/32" => .obowiazujacy
  | "DU/2022/1250" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2015/881"⟩, ⟨27, "DU/2022/1250"⟩, ⟨32, "DU/1997/44"⟩, ⟨33, "DU/2022/1250"⟩, ⟨34, "DU/2022/1250"⟩, ⟨40, "DU/2011/1368"⟩, ⟨41, "DU/2011/1368"⟩, ⟨55, "DU/2011/1368"⟩, ⟨60, "DU/2011/1368"⟩, ⟨123, "DU/2011/1368"⟩, ⟨126, "DU/2022/1250"⟩, ⟨175, "DU/2011/1368"⟩, ⟨211, "DU/2015/881"⟩, ⟨212, "DU/2015/881"⟩, ⟨270, "DU/2017/32"⟩, ⟨270, "DU/2016/542"⟩, ⟨271, "DU/2017/32"⟩, ⟨280, "DU/2009/11"⟩, ⟨344, "DU/2013/21"⟩, ⟨466, "DU/2013/21"⟩, ⟨491, "DU/2011/1368"⟩, ⟨582, "DU/1960/168"⟩, ⟨583, "DU/1960/168"⟩, ⟨584, "DU/1960/168"⟩, ⟨594, "DU/2015/881"⟩, ⟨651, "DU/1991/131"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_243
