import PlLaw.Ext

/-! DU/2021/464: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_464
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/62" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1403" => .uchylony
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2015/1274" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2024/1840" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2015/1274"⟩, ⟨11, "DU/1982/214"⟩, ⟨13, "DU/1974/141"⟩, ⟨14, "DU/2015/1274"⟩, ⟨20, "DU/1974/141"⟩, ⟨23, "DU/2006/1592"⟩, ⟨41, "DU/2008/1505"⟩, ⟨47, "DU/2019/1622"⟩, ⟨50, "DU/2015/1274"⟩, ⟨56, "DU/2008/1505"⟩, ⟨57, "DU/2010/1228"⟩, ⟨92, "DU/2008/1505"⟩, ⟨110, "DU/1974/141"⟩, ⟨145, "DU/1974/141"⟩, ⟨147, "DU/2008/1505"⟩, ⟨148, "DU/1974/141"⟩, ⟨156, "DU/1974/141"⟩, ⟨159, "DU/2008/1505"⟩, ⟨162, "DU/1974/141"⟩, ⟨192, "DU/2022/655"⟩, ⟨192, "DU/2006/710"⟩, ⟨258, "DU/2000/580"⟩, ⟨277, "DU/2001/1353"⟩, ⟨277, "DU/2018/138"⟩, ⟨313, "DU/2010/1228"⟩, ⟨332, "DU/2008/1505"⟩, ⟨341, "DU/2008/1505"⟩, ⟨367, "DU/2008/1505"⟩, ⟨368, "DU/2008/1505"⟩, ⟨369, "DU/1996/492"⟩, ⟨369, "DU/2008/1505"⟩, ⟨370, "DU/2008/1505"⟩, ⟨375, "DU/2008/1505"⟩, ⟨378, "DU/2008/1505"⟩, ⟨385, "DU/2008/1505"⟩, ⟨386, "DU/2008/1505"⟩, ⟨408, "DU/1974/141"⟩, ⟨423, "DU/1974/141"⟩, ⟨427, "DU/1974/141"⟩, ⟨498, "DU/1959/62"⟩, ⟨504, "DU/1974/141"⟩, ⟨522, "DU/2008/1505"⟩, ⟨581, "DU/1998/1016"⟩, ⟨583, "DU/1998/1016"⟩, ⟨586, "DU/2024/1840"⟩, ⟨624, "DU/2016/904"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨584, "DU/2001/1403"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_464
