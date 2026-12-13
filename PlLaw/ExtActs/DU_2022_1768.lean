import PlLaw.Ext

/-! DU/2022/1768: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1768
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2018/2161" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2021/1491" => .obowiazujacy
  | "DU/2021/1540" => .uchylony
  | "DU/2021/162" => .uchylony
  | "DU/2021/2008" => .uchylony
  | "DU/2021/2052" => .obowiazujacy
  | "DU/2021/2095" => .uchylony
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2021/2106" => .obowiazujacy
  | "DU/2021/217" => .uchylony
  | "DU/2021/2269" => .obowiazujacy
  | "DU/2021/2328" => .obowiazujacy
  | "DU/2021/2351" => .uchylony
  | "DU/2021/735" => .uchylony
  | "DU/2022/1002" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/1297" => .uchylony
  | "DU/2022/1301" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/1549" => .obowiazujacy
  | "DU/2022/1557" => .obowiazujacy
  | "DU/2022/1561" => .obowiazujacy
  | "DU/2022/1570" => .obowiazujacy
  | "DU/2022/1634" => .uchylony
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/1693" => .uchylony
  | "DU/2022/1722" => .obowiazujacy
  | "DU/2022/1725" => .obowiazujacy
  | "DU/2022/1726" => .obowiazujacy
  | "DU/2022/1747" => .obowiazujacy
  | "DU/2022/176" => .uchylony
  | "DU/2022/1768" => .obowiazujacy
  | "DU/2022/24" => .obowiazujacy
  | "DU/2022/505" => .uchylony
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/659" => .uchylony
  | "DU/2022/88" => .obowiazujacy
  | "DU/2022/974" => .obowiazujacy
  | "DU/2022/988" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/655"⟩, ⟨0, "DU/2022/1561"⟩, ⟨0, "DU/2018/2161"⟩, ⟨121, "DU/2021/2052"⟩, ⟨121, "DU/2021/2269"⟩, ⟨121, "DU/2021/2328"⟩, ⟨121, "DU/2022/1726"⟩, ⟨121, "DU/1971/114"⟩, ⟨124, "DU/1985/60"⟩, ⟨182, "DU/2022/88"⟩, ⟨182, "DU/2022/1557"⟩, ⟨182, "DU/1994/414"⟩, ⟨183, "DU/2022/1079"⟩, ⟨183, "DU/2022/1726"⟩, ⟨183, "DU/1994/627"⟩, ⟨188, "DU/2022/1549"⟩, ⟨188, "DU/1996/622"⟩, ⟨197, "DU/2022/1002"⟩, ⟨197, "DU/1997/602"⟩, ⟨272, "DU/2003/721"⟩, ⟨273, "DU/2022/1692"⟩, ⟨273, "DU/2022/1725"⟩, ⟨273, "DU/2022/1747"⟩, ⟨273, "DU/2009/1240"⟩, ⟨274, "DU/2020/374"⟩, ⟨277, "DU/2022/1692"⟩, ⟨277, "DU/2022/1725"⟩, ⟨277, "DU/2022/1747"⟩, ⟨277, "DU/2022/1768"⟩, ⟨277, "DU/2021/2105"⟩, ⟨277, "DU/2021/2106"⟩, ⟨277, "DU/2022/1488"⟩, ⟨277, "DU/2009/1240"⟩, ⟨277, "DU/1994/591"⟩, ⟨278, "DU/2009/1240"⟩, ⟨283, "DU/2009/1240"⟩, ⟨291, "DU/2022/1722"⟩, ⟨291, "DU/1993/34"⟩, ⟨301, "DU/1997/926"⟩, ⟨303, "DU/2021/2105"⟩, ⟨303, "DU/2022/24"⟩, ⟨303, "DU/2022/974"⟩, ⟨303, "DU/2022/1570"⟩, ⟨303, "DU/2021/1491"⟩, ⟨303, "DU/2021/2052"⟩, ⟨303, "DU/2022/1301"⟩, ⟨303, "DU/2018/646"⟩, ⟨303, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/505"⟩, ⟨121, "DU/2021/2008"⟩, ⟨124, "DU/2022/1693"⟩, ⟨182, "DU/2021/2351"⟩, ⟨183, "DU/2022/659"⟩, ⟨188, "DU/2022/1297"⟩, ⟨197, "DU/2022/988"⟩, ⟨272, "DU/2022/176"⟩, ⟨273, "DU/2022/1634"⟩, ⟨274, "DU/2021/2095"⟩, ⟨277, "DU/2022/1634"⟩, ⟨277, "DU/2021/217"⟩, ⟨301, "DU/2021/1540"⟩, ⟨303, "DU/2021/162"⟩, ⟨303, "DU/2021/735"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1768
