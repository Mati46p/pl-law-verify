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
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/1999/636" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1071" => .uchylony
  | "DU/2000/176" => .uchylony
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/654" => .uchylony
  | "DU/2002/1397" => .uchylony
  | "DU/2002/694" => .uchylony
  | "DU/2002/967" => .uchylony
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1252" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/864" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/267" => .uchylony
  | "DU/2005/60" => .uchylony
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/1121" => .obowiazujacy
  | "DU/2006/1584" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2007/1655" => .uchylony
  | "DU/2007/404" => .uchylony
  | "DU/2007/74" => .uchylony
  | "DU/2007/850" => .obowiazujacy
  | "DU/2008/1056" => .obowiazujacy
  | "DU/2008/1058" => .obowiazujacy
  | "DU/2008/1420" => .uchylony
  | "DU/2008/1458" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2008/415" => .uchylony
  | "DU/2008/585" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨13, "DU/1960/168"⟩, ⟨32, "DU/2007/850"⟩, ⟨33, "DU/2000/306"⟩, ⟨34, "DU/2008/1458"⟩, ⟨34, "DU/1997/679"⟩, ⟨48, "DU/2004/864"⟩, ⟨49, "DU/1994/591"⟩, ⟨50, "DU/2008/585"⟩, ⟨50, "DU/2004/1291"⟩, ⟨126, "DU/2006/1121"⟩, ⟨170, "DU/1964/296"⟩, ⟨171, "DU/2000/1037"⟩, ⟨171, "DU/2005/1538"⟩, ⟨171, "DU/2006/708"⟩, ⟨171, "DU/2006/1119"⟩, ⟨171, "DU/2008/1056"⟩, ⟨224, "DU/1964/93"⟩, ⟨281, "DU/1997/926"⟩, ⟨281, "DU/2000/1037"⟩, ⟨330, "DU/2006/1121"⟩, ⟨368, "DU/1964/93"⟩, ⟨379, "DU/2008/1058"⟩, ⟨379, "DU/2008/1505"⟩, ⟨379, "DU/1996/561"⟩, ⟨379, "DU/1997/44"⟩, ⟨395, "DU/1964/93"⟩, ⟨445, "DU/2003/535"⟩, ⟨496, "DU/1974/141"⟩, ⟨503, "DU/1974/141"⟩, ⟨504, "DU/1999/636"⟩, ⟨505, "DU/1964/93"⟩, ⟨505, "DU/1974/141"⟩, ⟨519, "DU/1964/93"⟩, ⟨524, "DU/1974/141"⟩, ⟨529, "DU/1974/141"⟩, ⟨537, "DU/1974/141"⟩, ⟨538, "DU/1974/141"⟩, ⟨541, "DU/1974/141"⟩, ⟨546, "DU/2004/1252"⟩, ⟨556, "DU/1991/350"⟩, ⟨561, "DU/1974/141"⟩, ⟨563, "DU/1992/86"⟩, ⟨574, "DU/1974/141"⟩, ⟨588, "DU/1974/141"⟩, ⟨613, "DU/1998/887"⟩, ⟨622, "DU/2000/1037"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨13, "DU/2000/1071"⟩, ⟨34, "DU/2006/1584"⟩, ⟨49, "DU/2002/694"⟩, ⟨50, "DU/2007/404"⟩, ⟨281, "DU/2005/60"⟩, ⟨379, "DU/2007/1655"⟩, ⟨379, "DU/2008/1420"⟩, ⟨379, "DU/2002/1397"⟩, ⟨379, "DU/2002/967"⟩, ⟨379, "DU/1996/493"⟩, ⟨379, "DU/2004/177"⟩, ⟨496, "DU/1998/94"⟩, ⟨504, "DU/2005/267"⟩, ⟨549, "DU/2008/415"⟩, ⟨549, "DU/2004/1001"⟩, ⟨556, "DU/2000/176"⟩, ⟨563, "DU/2000/654"⟩, ⟨613, "DU/2007/74"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_1569
