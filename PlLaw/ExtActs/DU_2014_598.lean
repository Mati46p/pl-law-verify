import PlLaw.Ext

/-! DU/2014/598: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_598
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1252" => .obowiazujacy
  | "DU/2004/2572" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/1121" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2011/397" => .uchylony
  | "DU/2011/721" => .uchylony
  | "DU/2012/1544" => .obowiazujacy
  | "DU/2012/361" => .uchylony
  | "DU/2012/404" => .uchylony
  | "DU/2012/769" => .obowiazujacy
  | "DU/2012/908" => .obowiazujacy
  | "DU/2013/1291" => .obowiazujacy
  | "DU/2013/1442" => .uchylony
  | "DU/2013/170" => .uchylony
  | "DU/2013/182" => .uchylony
  | "DU/2013/216" => .uchylony
  | "DU/2013/674" => .uchylony
  | "DU/2014/272" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨206, "DU/1991/350"⟩, ⟨207, "DU/1991/425"⟩, ⟨210, "DU/1992/86"⟩, ⟨211, "DU/2013/1643"⟩, ⟨211, "DU/1996/561"⟩, ⟨212, "DU/1997/776"⟩, ⟨213, "DU/1998/887"⟩, ⟨219, "DU/2004/593"⟩, ⟨223, "DU/2004/1252"⟩, ⟨230, "DU/2006/1121"⟩, ⟨236, "DU/2012/769"⟩, ⟨236, "DU/2012/1544"⟩, ⟨236, "DU/2007/589"⟩, ⟨239, "DU/2011/1385"⟩, ⟨239, "DU/2012/908"⟩, ⟨239, "DU/2013/1291"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2013/674"⟩, ⟨0, "DU/2004/1001"⟩, ⟨206, "DU/2012/361"⟩, ⟨207, "DU/2004/2572"⟩, ⟨210, "DU/2011/397"⟩, ⟨211, "DU/2013/216"⟩, ⟨212, "DU/2011/721"⟩, ⟨213, "DU/2013/1442"⟩, ⟨219, "DU/2013/182"⟩, ⟨223, "DU/2013/170"⟩, ⟨230, "DU/2014/272"⟩, ⟨236, "DU/2012/404"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_598
