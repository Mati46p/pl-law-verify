import PlLaw.Ext

/-! DU/2008/1056: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_1056
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1967/220" => .uchylony
  | "DU/1974/85" => .uchylony
  | "DU/1990/398" => .uchylony
  | "DU/1991/408" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1996/722" => .obowiazujacy
  | "DU/1997/164" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/95" => .uchylony
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/271" => .uchylony
  | "DU/2001/499" => .uchylony
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1385" => .uchylony
  | "DU/2002/1433" => .uchylony
  | "DU/2003/1151" => .uchylony
  | "DU/2003/1590" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2004/872" => .uchylony
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2005/68" => .uchylony
  | "DU/2006/1539" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2007/921" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2005/565"⟩, ⟨1, "DU/1964/296"⟩, ⟨13, "DU/1994/591"⟩, ⟨22, "DU/1996/722"⟩, ⟨23, "DU/1997/164"⟩, ⟨27, "DU/1997/553"⟩, ⟨30, "DU/1997/604"⟩, ⟨33, "DU/1997/939"⟩, ⟨39, "DU/1998/887"⟩, ⟨42, "DU/2000/1099"⟩, ⟨49, "DU/2001/627"⟩, ⟨50, "DU/2002/1204"⟩, ⟨61, "DU/2004/593"⟩, ⟨75, "DU/2005/1538"⟩, ⟨78, "DU/2005/1539"⟩, ⟨79, "DU/2006/708"⟩, ⟨80, "DU/2006/1539"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨7, "DU/1967/220"⟩, ⟨10, "DU/1974/85"⟩, ⟨11, "DU/1990/398"⟩, ⟨12, "DU/1991/408"⟩, ⟨40, "DU/1999/95"⟩, ⟨41, "DU/2000/271"⟩, ⟨48, "DU/2001/499"⟩, ⟨51, "DU/2002/1385"⟩, ⟨54, "DU/2002/1433"⟩, ⟨57, "DU/2003/1151"⟩, ⟨58, "DU/2003/1590"⟩, ⟨67, "DU/2004/872"⟩, ⟨70, "DU/2004/1001"⟩, ⟨71, "DU/2004/1807"⟩, ⟨72, "DU/2005/68"⟩, ⟨81, "DU/2007/921"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_1056
