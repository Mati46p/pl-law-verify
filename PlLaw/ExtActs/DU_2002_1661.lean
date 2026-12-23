import PlLaw.Ext

/-! DU/2002/1661: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1661
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1995/243" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1250" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/504" => .obowiazujacy
  | "DU/2010/530" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/322" => .obowiazujacy
  | "DU/2012/769" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2015/881" => .obowiazujacy
  | "DU/2019/1214" => .obowiazujacy
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨18, "DU/1997/348"⟩, ⟨29, "DU/2009/1240"⟩, ⟨29, "DU/2012/769"⟩, ⟨35, "DU/2012/769"⟩, ⟨40, "DU/1999/930"⟩, ⟨50, "DU/2015/1844"⟩, ⟨51, "DU/2015/238"⟩, ⟨52, "DU/1997/939"⟩, ⟨53, "DU/2001/508"⟩, ⟨54, "DU/2000/1037"⟩, ⟨55, "DU/2000/1250"⟩, ⟨56, "DU/2019/1214"⟩, ⟨58, "DU/2002/1007"⟩, ⟨61, "DU/2005/1538"⟩, ⟨62, "DU/1997/940"⟩, ⟨63, "DU/2005/1539"⟩, ⟨64, "DU/2022/1488"⟩, ⟨67, "DU/2004/2135"⟩, ⟨68, "DU/2010/857"⟩, ⟨75, "DU/2011/322"⟩, ⟨77, "DU/2001/811"⟩, ⟨78, "DU/1985/49"⟩, ⟨79, "DU/2004/880"⟩, ⟨80, "DU/2015/881"⟩, ⟨81, "DU/1995/243"⟩, ⟨84, "DU/1998/1016"⟩, ⟨85, "DU/1993/211"⟩, ⟨86, "DU/1994/83"⟩, ⟨88, "DU/2005/1485"⟩, ⟨89, "DU/2001/1381"⟩, ⟨90, "DU/2009/504"⟩, ⟨91, "DU/2010/530"⟩, ⟨92, "DU/2012/769"⟩, ⟨93, "DU/1997/348"⟩, ⟨94, "DU/1966/151"⟩, ⟨95, "DU/2021/1177"⟩, ⟨96, "DU/2024/1221"⟩, ⟨98, "DU/1999/930"⟩, ⟨99, "DU/1999/930"⟩, ⟨100, "DU/1999/930"⟩, ⟨101, "DU/1999/930"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1661
