import PlLaw.Ext

/-! DU/2016/1206: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1206
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2016/1206" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/1084" => .uchylony
  | "DU/2020/1406" => .uchylony
  | "DU/2020/170" => .uchylony
  | "DU/2020/2123" => .obowiazujacy
  | "DU/2020/680" => .uchylony
  | "DU/2021/1163" => .obowiazujacy
  | "DU/2021/1491" => .obowiazujacy
  | "DU/2021/1540" => .uchylony
  | "DU/2021/1598" => .obowiazujacy
  | "DU/2021/170" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | "DU/2021/735" => .uchylony
  | "DU/2021/802" => .obowiazujacy
  | "DU/2021/994" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2020/2123"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2016/1206"⟩, ⟨1, "DU/2020/2123"⟩, ⟨12, "DU/1992/86"⟩, ⟨14, "DU/2018/649"⟩, ⟨15, "DU/2021/234"⟩, ⟨15, "DU/2011/1368"⟩, ⟨16, "DU/2021/170"⟩, ⟨16, "DU/2018/1629"⟩, ⟨32, "DU/2011/1368"⟩, ⟨34, "DU/2021/1491"⟩, ⟨34, "DU/1960/168"⟩, ⟨47, "DU/2021/1598"⟩, ⟨47, "DU/1997/926"⟩, ⟨63, "DU/2021/802"⟩, ⟨63, "DU/2021/1163"⟩, ⟨63, "DU/1995/702"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1084"⟩, ⟨12, "DU/2020/1406"⟩, ⟨14, "DU/2021/994"⟩, ⟨15, "DU/2020/680"⟩, ⟨34, "DU/2021/735"⟩, ⟨47, "DU/2021/1540"⟩, ⟨63, "DU/2020/170"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1206
