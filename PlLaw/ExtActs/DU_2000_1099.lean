import PlLaw.Ext

/-! DU/2000/1099: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_1099
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/59" => .obowiazujacy
  | "DU/1996/491" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/983" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2010/530" => .obowiazujacy
  | "DU/2013/1289" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2018/9" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2005/1538"⟩, ⟨6, "DU/1997/348"⟩, ⟨8, "DU/1997/348"⟩, ⟨11, "DU/2005/1538"⟩, ⟨24, "DU/2005/1538"⟩, ⟨29, "DU/2005/1539"⟩, ⟨37, "DU/2005/1538"⟩, ⟨38, "DU/2005/1538"⟩, ⟨40, "DU/2005/1538"⟩, ⟨44, "DU/2018/9"⟩, ⟨54, "DU/2005/1538"⟩, ⟨56, "DU/2005/1538"⟩, ⟨58, "DU/2005/1538"⟩, ⟨59, "DU/2005/1538"⟩, ⟨60, "DU/2005/1538"⟩, ⟨61, "DU/2005/1538"⟩, ⟨63, "DU/2005/1538"⟩, ⟨65, "DU/2005/1538"⟩, ⟨66, "DU/2005/1538"⟩, ⟨68, "DU/2005/1538"⟩, ⟨70, "DU/2005/1538"⟩, ⟨71, "DU/2005/1538"⟩, ⟨72, "DU/2005/1538"⟩, ⟨73, "DU/2005/1538"⟩, ⟨74, "DU/2005/1538"⟩, ⟨75, "DU/2018/9"⟩, ⟨83, "DU/2018/9"⟩, ⟨86, "DU/2005/1538"⟩, ⟨95, "DU/2000/1037"⟩, ⟨96, "DU/2005/1539"⟩, ⟨112, "DU/1997/348"⟩, ⟨119, "DU/2000/1037"⟩, ⟨122, "DU/2005/1538"⟩, ⟨127, "DU/1997/348"⟩, ⟨128, "DU/2000/983"⟩, ⟨135, "DU/1994/591"⟩, ⟨140, "DU/2018/9"⟩, ⟨141, "DU/1964/93"⟩, ⟨181, "DU/2005/1538"⟩, ⟨183, "DU/2018/9"⟩, ⟨185, "DU/2005/1538"⟩, ⟨186, "DU/2005/1538"⟩, ⟨193, "DU/2005/1538"⟩, ⟨215, "DU/2005/1538"⟩, ⟨218, "DU/2005/1538"⟩, ⟨222, "DU/2005/1538"⟩, ⟨226, "DU/2005/1537"⟩, ⟨226, "DU/2006/1119"⟩, ⟨237, "DU/2000/1037"⟩, ⟨281, "DU/2005/1537"⟩, ⟨284, "DU/2005/1538"⟩, ⟨307, "DU/1964/93"⟩, ⟨308, "DU/1964/93"⟩, ⟨309, "DU/1964/93"⟩, ⟨324, "DU/2005/1538"⟩, ⟨341, "DU/2005/1538"⟩, ⟨383, "DU/2001/508"⟩, ⟨383, "DU/2005/1539"⟩, ⟨383, "DU/2005/1537"⟩, ⟨406, "DU/2000/1037"⟩, ⟨433, "DU/1964/93"⟩, ⟨434, "DU/1964/93"⟩, ⟨450, "DU/2005/1538"⟩, ⟨451, "DU/2005/1538"⟩, ⟨452, "DU/2005/1538"⟩, ⟨453, "DU/2005/1538"⟩, ⟨456, "DU/2005/1537"⟩, ⟨468, "DU/2005/1537"⟩, ⟨499, "DU/2005/1538"⟩, ⟨512, "DU/2016/1947"⟩, ⟨513, "DU/1995/59"⟩, ⟨516, "DU/1990/179"⟩, ⟨517, "DU/2002/676"⟩, ⟨518, "DU/2001/1353"⟩, ⟨519, "DU/1990/462"⟩, ⟨521, "DU/2013/1289"⟩, ⟨522, "DU/1997/348"⟩, ⟨523, "DU/1996/491"⟩, ⟨526, "DU/2010/530"⟩, ⟨527, "DU/2006/1119"⟩, ⟨586, "DU/2005/1539"⟩, ⟨594, "DU/2005/1539"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_1099
