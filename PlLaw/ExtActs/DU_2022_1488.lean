import PlLaw.Ext

/-! DU/2022/1488: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1488
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/59" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/491" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2013/1289" => .obowiazujacy
  | "DU/2014/1863" => .obowiazujacy
  | "DU/2015/1925" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨12, "DU/1994/591"⟩, ⟨13, "DU/1994/591"⟩, ⟨15, "DU/2018/646"⟩, ⟨16, "DU/2018/649"⟩, ⟨20, "DU/2005/1537"⟩, ⟨57, "DU/2016/1947"⟩, ⟨58, "DU/1995/59"⟩, ⟨62, "DU/1990/179"⟩, ⟨63, "DU/1990/462"⟩, ⟨64, "DU/2006/708"⟩, ⟨65, "DU/2002/676"⟩, ⟨66, "DU/2001/1353"⟩, ⟨69, "DU/2013/1289"⟩, ⟨71, "DU/1996/491"⟩, ⟨78, "DU/2016/1947"⟩, ⟨81, "DU/2006/1119"⟩, ⟨93, "DU/2000/1037"⟩, ⟨95, "DU/1990/179"⟩, ⟨96, "DU/1996/491"⟩, ⟨97, "DU/2001/1353"⟩, ⟨98, "DU/2002/676"⟩, ⟨99, "DU/2006/708"⟩, ⟨100, "DU/2016/1947"⟩, ⟨101, "DU/2017/1089"⟩, ⟨140, "DU/1960/168"⟩, ⟨142, "DU/2005/1539"⟩, ⟨160, "DU/1994/591"⟩, ⟨164, "DU/2017/1089"⟩, ⟨167, "DU/2017/1089"⟩, ⟨178, "DU/2000/1037"⟩, ⟨205, "DU/1994/591"⟩, ⟨257, "DU/2005/1538"⟩, ⟨314, "DU/2015/1925"⟩, ⟨315, "DU/2014/1863"⟩, ⟨341, "DU/1995/654"⟩, ⟨350, "DU/2001/27"⟩, ⟨358, "DU/1995/654"⟩, ⟨397, "DU/2016/996"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1488
