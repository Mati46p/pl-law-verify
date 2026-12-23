import PlLaw.Ext

/-! DU/1994/535: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_535
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/2001/763" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2015/1916" => .obowiazujacy
  | "DU/2017/599" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/2015/1916"⟩, ⟨38, "DU/2006/1410"⟩, ⟨73, "DU/2001/763"⟩, ⟨79, "DU/2017/599"⟩, ⟨80, "DU/2017/599"⟩, ⟨82, "DU/2001/763"⟩, ⟨88, "DU/2005/1485"⟩, ⟨88, "DU/1982/230"⟩, ⟨100, "DU/2004/593"⟩, ⟨119, "DU/2004/2135"⟩, ⟨120, "DU/2006/1225"⟩, ⟨121, "DU/2011/696"⟩, ⟨166, "DU/2009/417"⟩, ⟨289, "DU/1964/296"⟩, ⟨349, "DU/1964/296"⟩, ⟨356, "DU/2004/593"⟩, ⟨388, "DU/2004/593"⟩, ⟨400, "DU/1964/296"⟩, ⟨413, "DU/1964/296"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_535
