import PlLaw.Ext

/-! DU/2010/616: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_616
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2008/730" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1036" => .obowiazujacy
  | "DU/2010/616" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2010/620" => .obowiazujacy
  | "DU/2012/756" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/1796" => .uchylony
  | "DU/2020/818" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/2279" => .uchylony
  | "DU/2022/2474" => .obowiazujacy
  | "DU/2022/2509" => .uchylony
  | "DU/2023/1270" => .uchylony
  | "DU/2023/1605" => .uchylony
  | "DU/2023/1720" => .obowiazujacy
  | "DU/2023/571" => .uchylony
  | "DU/2023/742" => .uchylony
  | "DU/2024/1034" => .uchylony
  | "DU/2024/227" => .obowiazujacy
  | "DU/2024/273" => .uchylony
  | "DU/2024/409" => .uchylony
  | "DU/2024/534" => .uchylony
  | "DU/2024/572" => .uchylony
  | "DU/2024/794" => .uchylony
  | "DU/2024/834" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2010/616"⟩, ⟨1, "DU/2024/227"⟩, ⟨2, "DU/2024/834"⟩, ⟨4, "DU/2024/227"⟩, ⟨5, "DU/2024/834"⟩, ⟨9, "DU/2009/1240"⟩, ⟨9, "DU/2018/1668"⟩, ⟨45, "DU/2024/834"⟩, ⟨45, "DU/2006/1592"⟩, ⟨59, "DU/1974/141"⟩, ⟨60, "DU/2008/1505"⟩, ⟨122, "DU/2018/1668"⟩, ⟨143, "DU/1974/141"⟩, ⟨177, "DU/2018/1668"⟩, ⟨190, "DU/1974/141"⟩, ⟨203, "DU/1964/93"⟩, ⟨216, "DU/1964/93"⟩, ⟨223, "DU/2018/1668"⟩, ⟨224, "DU/2018/1668"⟩, ⟨231, "DU/2018/1668"⟩, ⟨236, "DU/2018/1668"⟩, ⟨242, "DU/2018/1668"⟩, ⟨244, "DU/2024/834"⟩, ⟨244, "DU/2003/873"⟩, ⟨245, "DU/2020/818"⟩, ⟨245, "DU/2022/1079"⟩, ⟨245, "DU/2014/1146"⟩, ⟨246, "DU/2014/1146"⟩, ⟨255, "DU/2004/1546"⟩, ⟨258, "DU/2022/1079"⟩, ⟨259, "DU/2022/1079"⟩, ⟨267, "DU/1994/83"⟩, ⟨270, "DU/2018/1668"⟩, ⟨271, "DU/2010/619"⟩, ⟨308, "DU/2018/1668"⟩, ⟨312, "DU/2010/618"⟩, ⟨313, "DU/2010/619"⟩, ⟨316, "DU/2022/2474"⟩, ⟨316, "DU/2008/730"⟩, ⟨344, "DU/2018/1668"⟩, ⟨354, "DU/1960/168"⟩, ⟨385, "DU/2003/535"⟩, ⟨423, "DU/2009/1240"⟩, ⟨425, "DU/2009/1240"⟩, ⟨429, "DU/2009/1240"⟩, ⟨442, "DU/2023/1720"⟩, ⟨442, "DU/2019/2019"⟩, ⟨444, "DU/2010/620"⟩, ⟨444, "DU/2010/1036"⟩, ⟨444, "DU/2012/756"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/2279"⟩, ⟨9, "DU/2023/1270"⟩, ⟨9, "DU/2023/742"⟩, ⟨45, "DU/2024/273"⟩, ⟨60, "DU/2024/409"⟩, ⟨244, "DU/2023/571"⟩, ⟨255, "DU/2024/1034"⟩, ⟨267, "DU/2022/2509"⟩, ⟨271, "DU/2020/1796"⟩, ⟨312, "DU/2024/534"⟩, ⟨354, "DU/2024/572"⟩, ⟨385, "DU/2024/794"⟩, ⟨442, "DU/2023/1605"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_616
