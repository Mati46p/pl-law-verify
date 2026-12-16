import PlLaw.Ext

/-! DU/2019/1696: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1696
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1989/195" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2005/759" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1243" => .obowiazujacy
  | "DU/2012/1169" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2018/2192" => .obowiazujacy
  | "DU/2018/2232" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1696" => .obowiazujacy
  | "DU/2019/579" => .obowiazujacy
  | "DU/2019/848" => .obowiazujacy
  | "DU/2020/344" => .uchylony
  | "DU/2020/818" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/2240" => .uchylony
  | "DU/2023/1251" => .uchylony
  | "DU/2023/1270" => .uchylony
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/1440" => .obowiazujacy
  | "DU/2023/1465" => .uchylony
  | "DU/2023/1672" => .obowiazujacy
  | "DU/2023/20" => .obowiazujacy
  | "DU/2023/571" => .uchylony
  | "DU/2024/1081" => .obowiazujacy
  | "DU/2024/1089" => .obowiazujacy
  | "DU/2024/1165" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1243" => .obowiazujacy
  | "DU/2024/296" => .uchylony
  | "DU/2024/44" => .uchylony
  | "DU/2024/572" => .uchylony
  | "DU/2024/731" => .obowiazujacy
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2024/863" => .obowiazujacy
  | "DU/2024/935" => .uchylony
  | "DU/2024/949" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2019/1696"⟩, ⟨1, "DU/2024/731"⟩, ⟨2, "DU/2024/1081"⟩, ⟨4, "DU/2024/731"⟩, ⟨5, "DU/2024/1081"⟩, ⟨9, "DU/2023/1440"⟩, ⟨9, "DU/2019/848"⟩, ⟨14, "DU/2012/1169"⟩, ⟨14, "DU/2018/1217"⟩, ⟨17, "DU/2009/1240"⟩, ⟨33, "DU/2024/834"⟩, ⟨33, "DU/2003/873"⟩, ⟨40, "DU/2024/858"⟩, ⟨40, "DU/2024/1089"⟩, ⟨40, "DU/2024/1165"⟩, ⟨40, "DU/1997/776"⟩, ⟨42, "DU/2019/848"⟩, ⟨44, "DU/2023/20"⟩, ⟨44, "DU/2011/1243"⟩, ⟨54, "DU/2019/848"⟩, ⟨78, "DU/1960/168"⟩, ⟨80, "DU/1960/168"⟩, ⟨99, "DU/2024/731"⟩, ⟨103, "DU/1997/776"⟩, ⟨104, "DU/2024/949"⟩, ⟨104, "DU/2005/759"⟩, ⟨105, "DU/2015/1240"⟩, ⟨106, "DU/2003/873"⟩, ⟨107, "DU/2019/579"⟩, ⟨107, "DU/1989/195"⟩, ⟨108, "DU/1997/776"⟩, ⟨109, "DU/1997/776"⟩, ⟨136, "DU/2024/878"⟩, ⟨136, "DU/2024/1222"⟩, ⟨136, "DU/1974/141"⟩, ⟨173, "DU/1960/168"⟩, ⟨197, "DU/2024/1222"⟩, ⟨197, "DU/2002/1204"⟩, ⟨202, "DU/2023/1429"⟩, ⟨202, "DU/2023/1672"⟩, ⟨202, "DU/2024/834"⟩, ⟨202, "DU/2024/858"⟩, ⟨202, "DU/2024/1243"⟩, ⟨202, "DU/1998/1118"⟩, ⟨225, "DU/2002/1270"⟩, ⟨247, "DU/1960/168"⟩, ⟨265, "DU/1960/168"⟩, ⟨272, "DU/2009/1240"⟩, ⟨278, "DU/2020/818"⟩, ⟨278, "DU/2014/1146"⟩, ⟨279, "DU/2022/1079"⟩, ⟨285, "DU/2024/863"⟩, ⟨285, "DU/2024/1089"⟩, ⟨285, "DU/2018/2192"⟩, ⟨287, "DU/2024/731"⟩, ⟨321, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/2240"⟩, ⟨17, "DU/2023/1270"⟩, ⟨33, "DU/2023/571"⟩, ⟨40, "DU/2024/44"⟩, ⟨78, "DU/2024/572"⟩, ⟨105, "DU/2018/2232"⟩, ⟨136, "DU/2023/1465"⟩, ⟨197, "DU/2020/344"⟩, ⟨202, "DU/2023/1251"⟩, ⟨225, "DU/2024/935"⟩, ⟨285, "DU/2024/296"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1696
