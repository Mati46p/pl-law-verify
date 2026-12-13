import PlLaw.Ext

/-! DU/2021/794: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_794
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/149" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/75" => .obowiazujacy
  | "DU/1994/537" => .obowiazujacy
  | "DU/1996/395" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/1824" => .obowiazujacy
  | "DU/2015/693" => .obowiazujacy
  | "DU/2019/1168" => .uchylony
  | "DU/2020/1426" => .uchylony
  | "DU/2020/1428" => .obowiazujacy
  | "DU/2020/1578" => .obowiazujacy
  | "DU/2020/1820" => .uchylony
  | "DU/2020/1876" => .uchylony
  | "DU/2020/2369" => .obowiazujacy
  | "DU/2020/319" => .uchylony
  | "DU/2020/517" => .uchylony
  | "DU/2020/619" => .uchylony
  | "DU/2020/684" => .uchylony
  | "DU/2021/291" => .uchylony
  | "DU/2021/353" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/1578"⟩, ⟨0, "DU/2021/353"⟩, ⟨0, "DU/2015/693"⟩, ⟨7, "DU/1991/75"⟩, ⟨12, "DU/1991/149"⟩, ⟨13, "DU/1991/350"⟩, ⟨14, "DU/1994/537"⟩, ⟨18, "DU/1996/395"⟩, ⟨22, "DU/2021/353"⟩, ⟨22, "DU/1998/1118"⟩, ⟨25, "DU/2020/2369"⟩, ⟨25, "DU/2004/593"⟩, ⟨26, "DU/2006/1824"⟩, ⟨30, "DU/2020/1428"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/319"⟩, ⟨7, "DU/2020/517"⟩, ⟨12, "DU/2020/1820"⟩, ⟨13, "DU/2020/1426"⟩, ⟨14, "DU/2020/619"⟩, ⟨18, "DU/2019/1168"⟩, ⟨22, "DU/2021/291"⟩, ⟨25, "DU/2020/1876"⟩, ⟨26, "DU/2020/684"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_794
