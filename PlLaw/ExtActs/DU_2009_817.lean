import PlLaw.Ext

/-! DU/2009/817: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_817
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1950/336" => .obowiazujacy
  | "DU/1959/62" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1987/127" => .uchylony
  | "DU/1989/155" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/673" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/777" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/1156" => .uchylony
  | "DU/2000/1188" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2002/2059" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1299" => .uchylony
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/94" => .uchylony
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2007/905" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1950/336"⟩, ⟨3, "DU/1959/62"⟩, ⟨6, "DU/1974/141"⟩, ⟨12, "DU/1989/155"⟩, ⟨13, "DU/1989/163"⟩, ⟨16, "DU/1990/179"⟩, ⟨19, "DU/1990/462"⟩, ⟨22, "DU/1991/131"⟩, ⟨26, "DU/1991/464"⟩, ⟨29, "DU/1997/926"⟩, ⟨30, "DU/1994/535"⟩, ⟨35, "DU/1996/492"⟩, ⟨36, "DU/1997/557"⟩, ⟨37, "DU/1997/602"⟩, ⟨40, "DU/1997/673"⟩, ⟨41, "DU/1997/741"⟩, ⟨45, "DU/1997/740"⟩, ⟨46, "DU/1997/776"⟩, ⟨49, "DU/1997/777"⟩, ⟨50, "DU/2000/1188"⟩, ⟨55, "DU/2000/1321"⟩, ⟨56, "DU/2001/1381"⟩, ⟨59, "DU/2001/1371"⟩, ⟨60, "DU/2002/676"⟩, ⟨66, "DU/2003/789"⟩, ⟨76, "DU/2004/2135"⟩, ⟨77, "DU/2005/1485"⟩, ⟨78, "DU/2006/1225"⟩, ⟨79, "DU/2007/905"⟩, ⟨80, "DU/2007/1378"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨7, "DU/1987/127"⟩, ⟨23, "DU/1991/408"⟩, ⟨54, "DU/2000/1156"⟩, ⟨65, "DU/2002/2059"⟩, ⟨67, "DU/2003/1299"⟩, ⟨71, "DU/2004/94"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_817
