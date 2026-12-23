import PlLaw.Ext

/-! DU/2001/733: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_733
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/84" => .uchylony
  | "DU/1982/147" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/32" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/2001/734" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2021/11" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨20, "DU/1995/654"⟩, ⟨20, "DU/2021/11"⟩, ⟨35, "DU/1995/654"⟩, ⟨37, "DU/1964/296"⟩, ⟨38, "DU/2004/593"⟩, ⟨38, "DU/2011/887"⟩, ⟨146, "DU/1995/654"⟩, ⟨172, "DU/1995/654"⟩, ⟨173, "DU/1964/93"⟩, ⟨184, "DU/1997/776"⟩, ⟨196, "DU/1964/296"⟩, ⟨197, "DU/1964/296"⟩, ⟨209, "DU/1964/93"⟩, ⟨222, "DU/2002/1679"⟩, ⟨245, "DU/1964/93"⟩, ⟨254, "DU/2002/1679"⟩, ⟨273, "DU/1964/93"⟩, ⟨280, "DU/2002/1679"⟩, ⟨283, "DU/1982/147"⟩, ⟨320, "DU/1996/32"⟩, ⟨321, "DU/2003/535"⟩, ⟨358, "DU/2015/1777"⟩, ⟨376, "DU/2001/734"⟩, ⟨377, "DU/2001/734"⟩, ⟨383, "DU/2001/734"⟩, ⟨428, "DU/1964/93"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨428, "DU/1974/84"⟩, ⟨455, "DU/1994/509"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_733
