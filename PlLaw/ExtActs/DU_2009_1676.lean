import PlLaw.Ext

/-! DU/2009/1676: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_1676
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1996/475" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/1071" => .uchylony
  | "DU/2001/509" => .obowiazujacy
  | "DU/2002/1059" => .uchylony
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2005/1417" => .uchylony
  | "DU/2005/60" => .uchylony
  | "DU/2008/1112" => .obowiazujacy
  | "DU/2008/443" => .uchylony
  | "DU/2009/1188" => .uchylony
  | "DU/2009/1317" => .obowiazujacy
  | "DU/2009/156" => .obowiazujacy
  | "DU/2009/1628" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1960/168"⟩, ⟨3, "DU/1964/296"⟩, ⟨6, "DU/2009/1317"⟩, ⟨6, "DU/2009/1628"⟩, ⟨6, "DU/1982/124"⟩, ⟨7, "DU/1982/145"⟩, ⟨8, "DU/2008/829"⟩, ⟨8, "DU/2008/1112"⟩, ⟨8, "DU/2009/1317"⟩, ⟨8, "DU/1996/475"⟩, ⟨9, "DU/1997/926"⟩, ⟨12, "DU/2001/509"⟩, ⟨13, "DU/2002/1270"⟩, ⟨17, "DU/2009/156"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2000/1071"⟩, ⟨6, "DU/2009/1188"⟩, ⟨7, "DU/2002/1059"⟩, ⟨8, "DU/2008/443"⟩, ⟨9, "DU/2005/60"⟩, ⟨16, "DU/2005/1417"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_1676
