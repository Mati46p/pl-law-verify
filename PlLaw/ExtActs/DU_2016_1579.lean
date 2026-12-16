import PlLaw.Ext

/-! DU/2016/1579: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1579
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1450" => .uchylony
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2013/262" => .uchylony
  | "DU/2014/1662" => .obowiazujacy
  | "DU/2015/1893" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2023/2383" => .uchylony
  | "DU/2023/2760" => .obowiazujacy
  | "DU/2024/1045" => .uchylony
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1557" => .uchylony
  | "DU/2024/236" => .uchylony
  | "DU/2024/422" => .uchylony
  | "DU/2024/794" => .uchylony
  | "DU/2024/879" => .obowiazujacy
  | "DU/2024/935" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2024/1222"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2016/1579"⟩, ⟨1, "DU/2024/1222"⟩, ⟨35, "DU/2024/1222"⟩, ⟨35, "DU/2003/535"⟩, ⟨63, "DU/2003/535"⟩, ⟨76, "DU/2002/1270"⟩, ⟨159, "DU/2005/565"⟩, ⟨175, "DU/2005/565"⟩, ⟨182, "DU/2005/565"⟩, ⟨189, "DU/2005/565"⟩, ⟨192, "DU/2005/565"⟩, ⟨249, "DU/2005/565"⟩, ⟨259, "DU/2003/535"⟩, ⟨291, "DU/2005/565"⟩, ⟨299, "DU/2003/535"⟩, ⟨308, "DU/2005/565"⟩, ⟨311, "DU/2005/565"⟩, ⟨318, "DU/2005/565"⟩, ⟨322, "DU/2005/565"⟩, ⟨341, "DU/2005/565"⟩, ⟨356, "DU/2020/2320"⟩, ⟨358, "DU/2020/2320"⟩, ⟨372, "DU/2002/1270"⟩, ⟨402, "DU/2024/1222"⟩, ⟨402, "DU/2018/646"⟩, ⟨428, "DU/2002/1270"⟩, ⟨437, "DU/2002/1270"⟩, ⟨457, "DU/2018/646"⟩, ⟨496, "DU/2023/2760"⟩, ⟨496, "DU/2024/879"⟩, ⟨496, "DU/1997/926"⟩, ⟨500, "DU/2014/1662"⟩, ⟨500, "DU/2015/1893"⟩, ⟨521, "DU/2014/1662"⟩, ⟨521, "DU/2015/1893"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2024/422"⟩, ⟨35, "DU/2024/794"⟩, ⟨76, "DU/2024/935"⟩, ⟨159, "DU/2024/1557"⟩, ⟨356, "DU/2024/1045"⟩, ⟨402, "DU/2024/236"⟩, ⟨496, "DU/2023/2383"⟩, ⟨500, "DU/2013/262"⟩, ⟨500, "DU/2001/1450"⟩, ⟨502, "DU/2001/1450"⟩, ⟨505, "DU/2001/1450"⟩, ⟨506, "DU/2001/1450"⟩, ⟨507, "DU/2001/1450"⟩, ⟨508, "DU/2001/1450"⟩, ⟨517, "DU/2001/1450"⟩, ⟨518, "DU/2001/1450"⟩, ⟨521, "DU/2013/262"⟩, ⟨521, "DU/2001/1450"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1579
