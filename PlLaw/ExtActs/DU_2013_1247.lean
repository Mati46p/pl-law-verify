import PlLaw.Ext

/-! DU/2013/1247: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_1247
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1973/152" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1983/223" => .uchylony
  | "DU/1985/138" => .uchylony
  | "DU/1991/179" => .obowiazujacy
  | "DU/1991/27" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/753" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1083" => .uchylony
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2004/1529" => .uchylony
  | "DU/2004/2702" => .obowiazujacy
  | "DU/2005/1417" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2008/1158" => .uchylony
  | "DU/2008/856" => .uchylony
  | "DU/2009/1188" => .uchylony
  | "DU/2009/1708" => .obowiazujacy
  | "DU/2009/767" => .uchylony
  | "DU/2010/1326" => .obowiazujacy
  | "DU/2010/154" => .uchylony
  | "DU/2010/65" => .uchylony
  | "DU/2011/1038" => .obowiazujacy
  | "DU/2011/1430" => .obowiazujacy
  | "DU/2011/1599" => .uchylony
  | "DU/2011/59" => .uchylony
  | "DU/2012/621" => .uchylony
  | "DU/2012/637" => .obowiazujacy
  | "DU/2012/768" => .uchylony
  | "DU/2012/952" => .uchylony
  | "DU/2013/1036" => .obowiazujacy
  | "DU/2013/1149" => .obowiazujacy
  | "DU/2013/1150" => .uchylony
  | "DU/2013/1165" => .obowiazujacy
  | "DU/2013/1226" => .uchylony
  | "DU/2013/186" => .uchylony
  | "DU/2013/395" => .uchylony
  | "DU/2013/427" => .uchylony
  | "DU/2013/448" => .obowiazujacy
  | "DU/2013/482" => .uchylony
  | "DU/2013/765" => .obowiazujacy
  | "DU/2013/779" => .obowiazujacy
  | "DU/2013/829" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/555"⟩, ⟨285, "DU/2013/829"⟩, ⟨285, "DU/1971/114"⟩, ⟨296, "DU/1973/152"⟩, ⟨297, "DU/1982/124"⟩, ⟨298, "DU/1982/145"⟩, ⟨303, "DU/2011/1430"⟩, ⟨303, "DU/2012/637"⟩, ⟨307, "DU/2010/1326"⟩, ⟨307, "DU/2013/779"⟩, ⟨307, "DU/1991/27"⟩, ⟨308, "DU/1991/91"⟩, ⟨309, "DU/1991/179"⟩, ⟨310, "DU/1991/444"⟩, ⟨311, "DU/1995/713"⟩, ⟨312, "DU/1997/553"⟩, ⟨316, "DU/1997/557"⟩, ⟨321, "DU/2013/448"⟩, ⟨321, "DU/1997/753"⟩, ⟨322, "DU/2013/1036"⟩, ⟨322, "DU/2013/1149"⟩, ⟨322, "DU/1999/930"⟩, ⟨367, "DU/2013/662"⟩, ⟨367, "DU/2013/1165"⟩, ⟨367, "DU/2001/1070"⟩, ⟨368, "DU/2013/765"⟩, ⟨368, "DU/2001/1148"⟩, ⟨411, "DU/2002/676"⟩, ⟨412, "DU/2002/1661"⟩, ⟨416, "DU/2004/2702"⟩, ⟨418, "DU/2006/708"⟩, ⟨419, "DU/2006/709"⟩, ⟨420, "DU/2009/1708"⟩, ⟨421, "DU/2011/1038"⟩, ⟨421, "DU/2013/779"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨285, "DU/2013/482"⟩, ⟨296, "DU/1983/223"⟩, ⟨297, "DU/2009/1188"⟩, ⟨298, "DU/2010/65"⟩, ⟨303, "DU/2011/1599"⟩, ⟨303, "DU/1985/138"⟩, ⟨307, "DU/2009/767"⟩, ⟨308, "DU/2008/1158"⟩, ⟨309, "DU/2008/856"⟩, ⟨310, "DU/2011/59"⟩, ⟨311, "DU/2013/1226"⟩, ⟨321, "DU/2012/952"⟩, ⟨322, "DU/2013/186"⟩, ⟨366, "DU/2004/1529"⟩, ⟨366, "DU/2001/1083"⟩, ⟨367, "DU/2013/427"⟩, ⟨368, "DU/2013/395"⟩, ⟨411, "DU/2010/154"⟩, ⟨412, "DU/2012/768"⟩, ⟨417, "DU/2013/1150"⟩, ⟨417, "DU/2005/1417"⟩, ⟨418, "DU/2012/621"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_1247
