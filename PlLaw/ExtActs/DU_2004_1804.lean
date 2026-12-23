import PlLaw.Ext

/-! DU/2004/1804: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_1804
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/2000/904" => .uchylony
  | "DU/2001/1361" => .uchylony
  | "DU/2001/1368" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/509" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/1387" => .obowiazujacy
  | "DU/2002/2052" => .uchylony
  | "DU/2003/1116" => .uchylony
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2003/1503" => .uchylony
  | "DU/2003/363" => .obowiazujacy
  | "DU/2004/1693" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/591" => .obowiazujacy
  | "DU/2004/959" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/296"⟩, ⟨233, "DU/1964/93"⟩, ⟨234, "DU/2001/1368"⟩, ⟨234, "DU/2002/1387"⟩, ⟨234, "DU/2003/363"⟩, ⟨234, "DU/1982/147"⟩, ⟨235, "DU/2004/959"⟩, ⟨235, "DU/2004/1693"⟩, ⟨235, "DU/1993/211"⟩, ⟨236, "DU/1994/83"⟩, ⟨240, "DU/2001/509"⟩, ⟨240, "DU/2002/1271"⟩, ⟨240, "DU/2003/1152"⟩, ⟨245, "DU/1964/296"⟩, ⟨246, "DU/1964/296"⟩, ⟨248, "DU/2004/591"⟩, ⟨248, "DU/2001/27"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨234, "DU/2001/1361"⟩, ⟨235, "DU/2003/1503"⟩, ⟨236, "DU/2000/904"⟩, ⟨240, "DU/2002/2052"⟩, ⟨248, "DU/2003/1116"⟩, ⟨248, "DU/2004/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_1804
