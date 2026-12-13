import PlLaw.Ext

/-! DU/2020/148: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_148
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/2004/625" => .obowiazujacy
  | "DU/2006/127" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2018/1967" => .uchylony
  | "DU/2018/651" => .obowiazujacy
  | "DU/2019/1186" => .uchylony
  | "DU/2019/1214" => .obowiazujacy
  | "DU/2019/1398" => .uchylony
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/284" => .uchylony
  | "DU/2019/824" => .uchylony
  | "DU/2020/6" => .uchylony
  | "DU/2020/67" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/444"⟩, ⟨1, "DU/1994/414"⟩, ⟨4, "DU/1995/713"⟩, ⟨18, "DU/2019/1214"⟩, ⟨18, "DU/1999/549"⟩, ⟨26, "DU/2004/625"⟩, ⟨39, "DU/2006/127"⟩, ⟨43, "DU/2007/590"⟩, ⟨48, "DU/2018/651"⟩, ⟨51, "DU/2019/1214"⟩, ⟨51, "DU/2019/1495"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/6"⟩, ⟨1, "DU/2019/1186"⟩, ⟨4, "DU/2020/67"⟩, ⟨18, "DU/2019/284"⟩, ⟨26, "DU/2018/1967"⟩, ⟨39, "DU/2019/824"⟩, ⟨43, "DU/2019/1398"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_148
