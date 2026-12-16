import PlLaw.Ext

/-! DU/1997/24: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_24
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1985/170" => .uchylony
  | "DU/1991/493" => .obowiazujacy
  | "DU/1997/24" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/1280" => .obowiazujacy
  | "DU/2008/993" => .uchylony
  | "DU/2009/1323" => .uchylony
  | "DU/2017/1086" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1591" => .obowiazujacy
  | "DU/2019/1598" => .uchylony
  | "DU/2020/194" => .uchylony
  | "DU/2020/902" => .uchylony
  | "DU/2021/1491" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2021/177" => .uchylony
  | "DU/2021/2052" => .obowiazujacy
  | "DU/2021/2070" => .uchylony
  | "DU/2021/710" => .uchylony
  | "DU/2021/735" => .uchylony
  | "DU/2021/954" => .obowiazujacy
  | "DU/2022/91" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2021/1641"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1997/24"⟩, ⟨1, "DU/2021/1641"⟩, ⟨17, "DU/1991/493"⟩, ⟨68, "DU/1998/1016"⟩, ⟨117, "DU/2022/91"⟩, ⟨117, "DU/2007/1280"⟩, ⟨142, "DU/1991/493"⟩, ⟨207, "DU/2021/954"⟩, ⟨207, "DU/2003/1568"⟩, ⟨209, "DU/2019/1591"⟩, ⟨209, "DU/2017/1086"⟩, ⟨210, "DU/2017/1086"⟩, ⟨215, "DU/2021/1641"⟩, ⟨217, "DU/2005/565"⟩, ⟨236, "DU/2003/1568"⟩, ⟨236, "DU/2017/1086"⟩, ⟨237, "DU/2003/1568"⟩, ⟨241, "DU/2003/1568"⟩, ⟨259, "DU/1991/493"⟩, ⟨279, "DU/2021/1491"⟩, ⟨279, "DU/2021/2052"⟩, ⟨279, "DU/1960/168"⟩, ⟨385, "DU/2003/1568"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/902"⟩, ⟨17, "DU/2020/194"⟩, ⟨68, "DU/2021/177"⟩, ⟨117, "DU/2019/1598"⟩, ⟨207, "DU/2021/710"⟩, ⟨217, "DU/2021/2070"⟩, ⟨279, "DU/2021/735"⟩, ⟨352, "DU/2008/993"⟩, ⟨352, "DU/2009/1323"⟩, ⟨352, "DU/1985/170"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_24
