import PlLaw.Ext

/-! DU/2013/1247: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_1247
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1973/152" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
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
  | "DU/2004/2702" => .obowiazujacy
  | "DU/2005/1417" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2009/1708" => .obowiazujacy
  | "DU/2011/1038" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/555"⟩, ⟨2, "DU/1971/114"⟩, ⟨2, "DU/1991/179"⟩, ⟨2, "DU/2001/1070"⟩, ⟨2, "DU/2002/1661"⟩, ⟨2, "DU/2006/708"⟩, ⟨2, "DU/2011/1038"⟩, ⟨287, "DU/1971/114"⟩, ⟨298, "DU/1973/152"⟩, ⟨300, "DU/1982/145"⟩, ⟨309, "DU/1991/27"⟩, ⟨309, "DU/1997/555"⟩, ⟨310, "DU/1991/91"⟩, ⟨311, "DU/1991/179"⟩, ⟨312, "DU/1991/444"⟩, ⟨313, "DU/1995/713"⟩, ⟨314, "DU/1997/553"⟩, ⟨318, "DU/1997/557"⟩, ⟨323, "DU/1997/753"⟩, ⟨324, "DU/1999/930"⟩, ⟨340, "DU/1966/151"⟩, ⟨368, "DU/1997/555"⟩, ⟨370, "DU/2001/1148"⟩, ⟨412, "DU/2002/676"⟩, ⟨413, "DU/2002/1661"⟩, ⟨417, "DU/2004/2702"⟩, ⟨417, "DU/1997/555"⟩, ⟨418, "DU/1997/555"⟩, ⟨419, "DU/2006/708"⟩, ⟨420, "DU/2006/709"⟩, ⟨421, "DU/2009/1708"⟩, ⟨421, "DU/1997/555"⟩, ⟨422, "DU/2011/1038"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/1985/138"⟩, ⟨305, "DU/1985/138"⟩, ⟨368, "DU/2001/1083"⟩, ⟨418, "DU/2005/1417"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_1247
