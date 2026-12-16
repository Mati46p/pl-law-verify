import PlLaw.Ext

/-! DU/1983/173: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1983_173
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2017/1086" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2005/565"⟩, ⟨41, "DU/2005/565"⟩, ⟨86, "DU/1964/93"⟩, ⟨97, "DU/2017/1086"⟩, ⟨99, "DU/2017/1086"⟩, ⟨182, "DU/1960/168"⟩, ⟨241, "DU/1964/93"⟩, ⟨275, "DU/2017/1086"⟩, ⟨394, "DU/2019/2019"⟩, ⟨396, "DU/1993/211"⟩, ⟨457, "DU/1998/1016"⟩, ⟨495, "DU/2008/1505"⟩, ⟨495, "DU/1982/214"⟩, ⟨496, "DU/2010/618"⟩, ⟨496, "DU/1982/214"⟩, ⟨512, "DU/2003/873"⟩, ⟨538, "DU/2018/646"⟩, ⟨544, "DU/1982/210"⟩, ⟨563, "DU/2005/565"⟩, ⟨582, "DU/2005/565"⟩, ⟨637, "DU/1964/93"⟩, ⟨661, "DU/1997/926"⟩, ⟨663, "DU/1960/168"⟩, ⟨670, "DU/2018/646"⟩, ⟨684, "DU/1966/151"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨394, "DU/2004/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1983_173
