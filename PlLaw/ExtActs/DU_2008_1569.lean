import PlLaw.Ext

/-! DU/2008/1569: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_1569
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1996/493" => .uchylony
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1252" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1121" => .obowiazujacy
  | "DU/2007/850" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨12, "DU/1960/168"⟩, ⟨30, "DU/2007/850"⟩, ⟨31, "DU/2000/306"⟩, ⟨32, "DU/1997/679"⟩, ⟨46, "DU/1994/591"⟩, ⟨47, "DU/2004/1291"⟩, ⟨121, "DU/2006/1121"⟩, ⟨164, "DU/1964/296"⟩, ⟨165, "DU/2000/1037"⟩, ⟨165, "DU/2005/1538"⟩, ⟨218, "DU/1964/93"⟩, ⟨275, "DU/1997/926"⟩, ⟨275, "DU/2000/1037"⟩, ⟨284, "DU/2007/850"⟩, ⟨323, "DU/2006/1121"⟩, ⟨359, "DU/1964/93"⟩, ⟨370, "DU/1997/44"⟩, ⟨386, "DU/1964/93"⟩, ⟨432, "DU/2003/535"⟩, ⟨480, "DU/1974/141"⟩, ⟨487, "DU/1974/141"⟩, ⟨488, "DU/1999/636"⟩, ⟨489, "DU/1964/93"⟩, ⟨489, "DU/1974/141"⟩, ⟨502, "DU/1964/93"⟩, ⟨507, "DU/1974/141"⟩, ⟨512, "DU/1974/141"⟩, ⟨519, "DU/1974/141"⟩, ⟨520, "DU/1974/141"⟩, ⟨523, "DU/1974/141"⟩, ⟨528, "DU/2004/1252"⟩, ⟨530, "DU/2025/620"⟩, ⟨537, "DU/1991/350"⟩, ⟨541, "DU/1974/141"⟩, ⟨543, "DU/1992/86"⟩, ⟨553, "DU/1974/141"⟩, ⟨567, "DU/1974/141"⟩, ⟨591, "DU/1998/887"⟩, ⟨600, "DU/2000/1037"⟩, ⟨608, "DU/2016/2260"⟩, ⟨612, "DU/2016/2260"⟩, ⟨613, "DU/2016/2260"⟩, ⟨615, "DU/2025/620"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨370, "DU/1996/493"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_1569
