import PlLaw.Ext

/-! DU/2023/326: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_326
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1984/97" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2003/592" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2006/1121" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2023/326" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/2003/873"⟩, ⟨12, "DU/1964/296"⟩, ⟨14, "DU/2018/646"⟩, ⟨28, "DU/2011/1175"⟩, ⟨54, "DU/1992/86"⟩, ⟨114, "DU/2003/873"⟩, ⟨209, "DU/1997/553"⟩, ⟨273, "DU/1994/591"⟩, ⟨294, "DU/1994/591"⟩, ⟨303, "DU/1964/296"⟩, ⟨314, "DU/1964/296"⟩, ⟨440, "DU/2020/2320"⟩, ⟨493, "DU/2011/1175"⟩, ⟨502, "DU/1964/93"⟩, ⟨515, "DU/1964/296"⟩, ⟨518, "DU/1983/207"⟩, ⟨519, "DU/1991/350"⟩, ⟨532, "DU/1992/86"⟩, ⟨545, "DU/2023/326"⟩, ⟨556, "DU/1997/926"⟩, ⟨562, "DU/1998/887"⟩, ⟨563, "DU/2003/592"⟩, ⟨567, "DU/2005/1398"⟩, ⟨574, "DU/2006/1121"⟩, ⟨575, "DU/2018/723"⟩, ⟨579, "DU/1984/97"⟩, ⟨583, "DU/1997/769"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_326
