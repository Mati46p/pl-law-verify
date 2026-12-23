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
  | "DU/1998/94" => .uchylony
  | "DU/2000/1156" => .uchylony
  | "DU/2000/1188" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2000/295" => .uchylony
  | "DU/2000/383" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2002/2059" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1299" => .uchylony
  | "DU/2003/1502" => .uchylony
  | "DU/2003/1957" => .obowiazujacy
  | "DU/2003/199" => .uchylony
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/2603" => .uchylony
  | "DU/2004/2703" => .obowiazujacy
  | "DU/2004/531" => .uchylony
  | "DU/2004/94" => .uchylony
  | "DU/2005/1221" => .uchylony
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2005/1965" => .uchylony
  | "DU/2005/1997" => .uchylony
  | "DU/2005/2027" => .uchylony
  | "DU/2005/908" => .uchylony
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/693" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2007/1362" => .uchylony
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2007/1700" => .uchylony
  | "DU/2007/271" => .uchylony
  | "DU/2007/277" => .uchylony
  | "DU/2007/541" => .obowiazujacy
  | "DU/2007/710" => .uchylony
  | "DU/2007/874" => .uchylony
  | "DU/2007/89" => .uchylony
  | "DU/2007/905" => .obowiazujacy
  | "DU/2007/94" => .uchylony
  | "DU/2008/1027" => .uchylony
  | "DU/2008/1055" => .obowiazujacy
  | "DU/2008/1112" => .obowiazujacy
  | "DU/2008/1346" => .obowiazujacy
  | "DU/2008/1463" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2008/271" => .uchylony
  | "DU/2008/849" => .uchylony
  | "DU/2008/92" => .uchylony
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/106" => .obowiazujacy
  | "DU/2009/206" => .obowiazujacy
  | "DU/2009/33" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2009/591" => .uchylony
  | "DU/2009/7" => .uchylony
  | "DU/2009/800" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/2135"⟩, ⟨0, "DU/1950/336"⟩, ⟨3, "DU/1959/62"⟩, ⟨6, "DU/1974/141"⟩, ⟨12, "DU/1989/155"⟩, ⟨13, "DU/1989/163"⟩, ⟨16, "DU/1990/179"⟩, ⟨19, "DU/1990/462"⟩, ⟨22, "DU/1991/131"⟩, ⟨26, "DU/2008/1505"⟩, ⟨26, "DU/2009/100"⟩, ⟨26, "DU/2009/340"⟩, ⟨26, "DU/1991/464"⟩, ⟨30, "DU/1994/535"⟩, ⟨35, "DU/1996/492"⟩, ⟨36, "DU/1997/557"⟩, ⟨37, "DU/1997/602"⟩, ⟨40, "DU/1997/673"⟩, ⟨40, "DU/2000/383"⟩, ⟨41, "DU/1997/741"⟩, ⟨45, "DU/2006/708"⟩, ⟨45, "DU/2008/1055"⟩, ⟨45, "DU/2008/1112"⟩, ⟨45, "DU/1997/740"⟩, ⟨46, "DU/1997/776"⟩, ⟨49, "DU/1997/777"⟩, ⟨49, "DU/2003/1957"⟩, ⟨49, "DU/2004/2703"⟩, ⟨49, "DU/2006/471"⟩, ⟨50, "DU/2000/1188"⟩, ⟨55, "DU/2000/1321"⟩, ⟨56, "DU/2001/1381"⟩, ⟨59, "DU/2001/1371"⟩, ⟨60, "DU/2002/676"⟩, ⟨66, "DU/2003/789"⟩, ⟨67, "DU/2007/541"⟩, ⟨71, "DU/2008/1505"⟩, ⟨71, "DU/2009/106"⟩, ⟨71, "DU/2009/206"⟩, ⟨76, "DU/2004/2135"⟩, ⟨77, "DU/2005/1485"⟩, ⟨78, "DU/2006/1225"⟩, ⟨78, "DU/2008/1346"⟩, ⟨78, "DU/2008/1463"⟩, ⟨78, "DU/2008/1570"⟩, ⟨79, "DU/2007/905"⟩, ⟨79, "DU/2008/357"⟩, ⟨80, "DU/2009/33"⟩, ⟨80, "DU/2009/800"⟩, ⟨80, "DU/2007/1378"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2004/531"⟩, ⟨3, "DU/2000/295"⟩, ⟨6, "DU/1998/94"⟩, ⟨7, "DU/2007/710"⟩, ⟨7, "DU/1987/127"⟩, ⟨12, "DU/2005/1965"⟩, ⟨13, "DU/2005/2027"⟩, ⟨16, "DU/2007/277"⟩, ⟨19, "DU/2005/1997"⟩, ⟨22, "DU/2003/1502"⟩, ⟨23, "DU/2007/89"⟩, ⟨23, "DU/1991/408"⟩, ⟨26, "DU/2007/1700"⟩, ⟨35, "DU/2003/199"⟩, ⟨37, "DU/2005/908"⟩, ⟨41, "DU/2004/2603"⟩, ⟨45, "DU/2005/1221"⟩, ⟨46, "DU/2008/92"⟩, ⟨54, "DU/2006/693"⟩, ⟨54, "DU/2000/1156"⟩, ⟨56, "DU/2008/271"⟩, ⟨59, "DU/2007/874"⟩, ⟨65, "DU/2002/2059"⟩, ⟨66, "DU/2007/94"⟩, ⟨67, "DU/2007/271"⟩, ⟨67, "DU/2007/1362"⟩, ⟨67, "DU/2009/591"⟩, ⟨67, "DU/2003/1299"⟩, ⟨71, "DU/2008/849"⟩, ⟨71, "DU/2004/94"⟩, ⟨76, "DU/2008/1027"⟩, ⟨80, "DU/2009/7"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_817
