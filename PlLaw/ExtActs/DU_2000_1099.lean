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
  | "DU/2024/1881" => .obowiazujacy
  | "DU/2025/820" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2005/1538"⟩, ⟨5, "DU/1997/348"⟩, ⟨7, "DU/1997/348"⟩, ⟨10, "DU/2005/1538"⟩, ⟨23, "DU/2005/1538"⟩, ⟨29, "DU/2005/1539"⟩, ⟨35, "DU/2005/1538"⟩, ⟨36, "DU/2005/1538"⟩, ⟨38, "DU/2005/1538"⟩, ⟨42, "DU/2018/9"⟩, ⟨52, "DU/2005/1538"⟩, ⟨54, "DU/2005/1538"⟩, ⟨56, "DU/2005/1538"⟩, ⟨57, "DU/2005/1538"⟩, ⟨58, "DU/2005/1538"⟩, ⟨59, "DU/2005/1538"⟩, ⟨61, "DU/2005/1538"⟩, ⟨63, "DU/2005/1538"⟩, ⟨64, "DU/2005/1538"⟩, ⟨66, "DU/2005/1538"⟩, ⟨68, "DU/2005/1538"⟩, ⟨69, "DU/2005/1538"⟩, ⟨70, "DU/2005/1538"⟩, ⟨71, "DU/2005/1538"⟩, ⟨72, "DU/2005/1538"⟩, ⟨73, "DU/2018/9"⟩, ⟨81, "DU/2018/9"⟩, ⟨84, "DU/2005/1538"⟩, ⟨93, "DU/2000/1037"⟩, ⟨94, "DU/2005/1539"⟩, ⟨111, "DU/1997/348"⟩, ⟨118, "DU/2000/1037"⟩, ⟨121, "DU/2005/1538"⟩, ⟨126, "DU/1997/348"⟩, ⟨127, "DU/2000/983"⟩, ⟨133, "DU/1994/591"⟩, ⟨138, "DU/2018/9"⟩, ⟨139, "DU/1964/93"⟩, ⟨179, "DU/2018/9"⟩, ⟨181, "DU/2005/1538"⟩, ⟨183, "DU/2005/1538"⟩, ⟨190, "DU/2005/1538"⟩, ⟨212, "DU/2005/1538"⟩, ⟨215, "DU/2005/1538"⟩, ⟨219, "DU/2005/1538"⟩, ⟨223, "DU/2005/1537"⟩, ⟨223, "DU/2006/1119"⟩, ⟨234, "DU/2000/1037"⟩, ⟨279, "DU/2005/1537"⟩, ⟨282, "DU/2005/1538"⟩, ⟨305, "DU/1964/93"⟩, ⟨306, "DU/1964/93"⟩, ⟨307, "DU/1964/93"⟩, ⟨323, "DU/2005/1538"⟩, ⟨340, "DU/2005/1538"⟩, ⟨382, "DU/2001/508"⟩, ⟨382, "DU/2005/1539"⟩, ⟨382, "DU/2005/1537"⟩, ⟨406, "DU/2000/1037"⟩, ⟨433, "DU/1964/93"⟩, ⟨434, "DU/1964/93"⟩, ⟨450, "DU/2005/1538"⟩, ⟨452, "DU/2005/1538"⟩, ⟨453, "DU/2005/1538"⟩, ⟨454, "DU/2005/1538"⟩, ⟨457, "DU/2005/1537"⟩, ⟨469, "DU/2005/1537"⟩, ⟨500, "DU/2005/1538"⟩, ⟨513, "DU/2016/1947"⟩, ⟨514, "DU/1995/59"⟩, ⟨517, "DU/1990/179"⟩, ⟨518, "DU/2002/676"⟩, ⟨519, "DU/2001/1353"⟩, ⟨520, "DU/1990/462"⟩, ⟨522, "DU/2013/1289"⟩, ⟨523, "DU/1997/348"⟩, ⟨524, "DU/1996/491"⟩, ⟨527, "DU/2010/530"⟩, ⟨528, "DU/2006/1119"⟩, ⟨588, "DU/2005/1539"⟩, ⟨596, "DU/2005/1539"⟩, ⟨609, "DU/2024/1881"⟩, ⟨618, "DU/2025/820"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_1099
