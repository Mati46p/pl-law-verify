import PlLaw.Ext

/-! DU/1994/83: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_83
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1952/234" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/59" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1997/539" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1293" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/534" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨48, "DU/2017/59"⟩, ⟨48, "DU/2022/655"⟩, ⟨48, "DU/1991/425"⟩, ⟨49, "DU/2018/1293"⟩, ⟨64, "DU/2002/1204"⟩, ⟨65, "DU/2002/1204"⟩, ⟨67, "DU/2002/1204"⟩, ⟨76, "DU/2024/1221"⟩, ⟨96, "DU/1964/93"⟩, ⟨110, "DU/2018/1668"⟩, ⟨176, "DU/2002/1204"⟩, ⟨245, "DU/2018/1668"⟩, ⟨250, "DU/2021/1641"⟩, ⟨253, "DU/2018/1668"⟩, ⟨259, "DU/2010/618"⟩, ⟨259, "DU/2010/619"⟩, ⟨259, "DU/2019/534"⟩, ⟨265, "DU/1997/539"⟩, ⟨324, "DU/2009/1540"⟩, ⟨367, "DU/2010/618"⟩, ⟨425, "DU/2012/1529"⟩, ⟨583, "DU/1964/296"⟩, ⟨677, "DU/1964/59"⟩, ⟨790, "DU/1964/296"⟩, ⟨792, "DU/1964/296"⟩, ⟨793, "DU/1964/296"⟩, ⟨810, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨896, "DU/1952/234"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_83
