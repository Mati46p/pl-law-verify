import PlLaw.Ext

/-! DU/2017/2361: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_2361
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2014/827" => .obowiazujacy
  | "DU/2016/1823" => .obowiazujacy
  | "DU/2017/2361" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2025/1806" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/1964/93"⟩, ⟨21, "DU/1964/93"⟩, ⟨27, "DU/1997/939"⟩, ⟨55, "DU/2020/374"⟩, ⟨88, "DU/2020/374"⟩, ⟨100, "DU/1997/939"⟩, ⟨155, "DU/2018/646"⟩, ⟨160, "DU/2018/649"⟩, ⟨191, "DU/2018/646"⟩, ⟨209, "DU/2005/565"⟩, ⟨249, "DU/2021/1641"⟩, ⟨265, "DU/2020/374"⟩, ⟨270, "DU/1960/168"⟩, ⟨292, "DU/2003/1152"⟩, ⟨304, "DU/2020/374"⟩, ⟨305, "DU/2020/374"⟩, ⟨342, "DU/2020/374"⟩, ⟨400, "DU/2016/1823"⟩, ⟨413, "DU/2014/827"⟩, ⟨463, "DU/2014/827"⟩, ⟨548, "DU/2017/2361"⟩, ⟨586, "DU/2025/1806"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_2361
