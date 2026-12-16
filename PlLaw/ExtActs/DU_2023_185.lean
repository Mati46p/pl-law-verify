import PlLaw.Ext

/-! DU/2023/185: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_185
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/2000/1250" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/1844" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2021/1992" => .obowiazujacy
  | "DU/2021/2333" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | "DU/2022/684" => .obowiazujacy
  | "DU/2022/835" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/583"⟩, ⟨94, "DU/1990/179"⟩, ⟨99, "DU/1990/462"⟩, ⟨102, "DU/1991/350"⟩, ⟨103, "DU/1992/86"⟩, ⟨106, "DU/1995/654"⟩, ⟨111, "DU/2000/1250"⟩, ⟨112, "DU/2003/1176"⟩, ⟨126, "DU/2004/593"⟩, ⟨130, "DU/2006/1844"⟩, ⟨133, "DU/2011/814"⟩, ⟨134, "DU/2011/1039"⟩, ⟨135, "DU/2013/1650"⟩, ⟨142, "DU/2016/1947"⟩, ⟨145, "DU/2017/59"⟩, ⟨146, "DU/2017/1529"⟩, ⟨147, "DU/2020/374"⟩, ⟨148, "DU/2021/1992"⟩, ⟨151, "DU/2021/2333"⟩, ⟨152, "DU/2022/684"⟩, ⟨168, "DU/2022/835"⟩, ⟨200, "DU/2017/2203"⟩, ⟨200, "DU/2017/59"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_185
