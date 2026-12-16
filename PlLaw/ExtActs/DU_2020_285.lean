import PlLaw.Ext

/-! DU/2020/285: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_285
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1999/999" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2001/636" => .obowiazujacy
  | "DU/2003/2221" => .obowiazujacy
  | "DU/2004/287" => .obowiazujacy
  | "DU/2004/625" => .obowiazujacy
  | "DU/2005/68" => .uchylony
  | "DU/2006/1045" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/127" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/975" => .uchylony
  | "DU/2011/168" => .obowiazujacy
  | "DU/2015/222" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1401" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/44"⟩, ⟨40, "DU/1997/926"⟩, ⟨41, "DU/1999/999"⟩, ⟨42, "DU/2001/25"⟩, ⟨55, "DU/2001/636"⟩, ⟨56, "DU/2003/2221"⟩, ⟨76, "DU/2004/287"⟩, ⟨80, "DU/2004/625"⟩, ⟨86, "DU/2006/127"⟩, ⟨87, "DU/2006/1045"⟩, ⟨88, "DU/2006/1225"⟩, ⟨93, "DU/2008/1505"⟩, ⟨98, "DU/2011/168"⟩, ⟨105, "DU/2015/222"⟩, ⟨106, "DU/2019/1401"⟩, ⟨139, "DU/2018/646"⟩, ⟨144, "DU/1974/141"⟩, ⟨146, "DU/2008/1505"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨81, "DU/2005/68"⟩, ⟨101, "DU/2009/975"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_285
