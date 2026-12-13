import PlLaw.Ext

/-! DU/2015/982: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_982
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/2003/592" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2012/803" => .uchylony
  | "DU/2013/885" => .uchylony
  | "DU/2014/121" => .uchylony
  | "DU/2014/201" => .uchylony
  | "DU/2015/351" => .uchylony
  | "DU/2015/415" => .obowiazujacy
  | "DU/2015/672" => .uchylony
  | "DU/2015/765" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/1964/93"⟩, ⟨12, "DU/2003/592"⟩, ⟨25, "DU/2014/501"⟩, ⟨25, "DU/2015/895"⟩, ⟨150, "DU/1960/168"⟩, ⟨170, "DU/2009/1240"⟩, ⟨210, "DU/2015/415"⟩, ⟨210, "DU/2015/765"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨6, "DU/2014/121"⟩, ⟨12, "DU/2012/803"⟩, ⟨25, "DU/2014/201"⟩, ⟨170, "DU/2013/885"⟩, ⟨203, "DU/2015/351"⟩, ⟨203, "DU/2015/672"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_982
