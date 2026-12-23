import PlLaw.Ext

/-! DU/2015/1419: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1419
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/2003/2221" => .obowiazujacy
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/76" => .obowiazujacy
  | "DU/2004/897" => .obowiazujacy
  | "DU/2009/799" => .obowiazujacy
  | "DU/2010/1486" => .obowiazujacy
  | "DU/2011/1016" => .obowiazujacy
  | "DU/2011/868" => .uchylony
  | "DU/2012/1512" => .obowiazujacy
  | "DU/2012/633" => .uchylony
  | "DU/2013/50" => .uchylony
  | "DU/2014/101" => .uchylony
  | "DU/2014/1104" => .uchylony
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2014/1619" => .uchylony
  | "DU/2015/165" => .obowiazujacy
  | "DU/2015/807" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2012/1512"⟩, ⟨0, "DU/2014/1146"⟩, ⟨0, "DU/2004/386"⟩, ⟨41, "DU/1964/296"⟩, ⟨42, "DU/1966/151"⟩, ⟨43, "DU/2004/76"⟩, ⟨44, "DU/2003/2221"⟩, ⟨116, "DU/2013/1272"⟩, ⟨116, "DU/2015/165"⟩, ⟨116, "DU/2004/897"⟩, ⟨143, "DU/2009/799"⟩, ⟨143, "DU/2010/1486"⟩, ⟨143, "DU/2011/1016"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2012/633"⟩, ⟨41, "DU/2014/101"⟩, ⟨42, "DU/2014/1619"⟩, ⟨43, "DU/2015/807"⟩, ⟨44, "DU/2011/868"⟩, ⟨116, "DU/2013/50"⟩, ⟨150, "DU/2014/1104"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1419
