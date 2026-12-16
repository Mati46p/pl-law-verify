import PlLaw.Ext

/-! DU/2004/2507: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_2507
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2004/2507" => .obowiazujacy
  | "DU/2007/1033" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/2073" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/33" => .obowiazujacy
  | "DU/2021/648" => .uchylony
  | "DU/2023/1082" => .uchylony
  | "DU/2023/1270" => .uchylony
  | "DU/2023/1354" => .uchylony
  | "DU/2023/1356" => .uchylony
  | "DU/2023/1450" => .obowiazujacy
  | "DU/2023/1465" => .uchylony
  | "DU/2023/1478" => .uchylony
  | "DU/2023/1597" => .obowiazujacy
  | "DU/2023/1681" => .obowiazujacy
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1762" => .obowiazujacy
  | "DU/2023/1890" => .obowiazujacy
  | "DU/2023/1933" => .obowiazujacy
  | "DU/2023/1963" => .obowiazujacy
  | "DU/2023/2029" => .obowiazujacy
  | "DU/2023/569" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1762"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2004/2507"⟩, ⟨1, "DU/2023/1762"⟩, ⟨44, "DU/2023/1688"⟩, ⟨44, "DU/2023/1890"⟩, ⟨44, "DU/2023/1963"⟩, ⟨44, "DU/2023/2029"⟩, ⟨44, "DU/2017/1566"⟩, ⟨45, "DU/2023/1597"⟩, ⟨45, "DU/2007/1033"⟩, ⟨56, "DU/1995/713"⟩, ⟨57, "DU/2019/33"⟩, ⟨128, "DU/1974/141"⟩, ⟨172, "DU/1974/141"⟩, ⟨179, "DU/2023/1688"⟩, ⟨179, "DU/2023/1933"⟩, ⟨179, "DU/1991/444"⟩, ⟨183, "DU/1995/713"⟩, ⟨185, "DU/2023/1450"⟩, ⟨185, "DU/2018/2073"⟩, ⟨185, "DU/2023/1681"⟩, ⟨185, "DU/2023/1762"⟩, ⟨185, "DU/1982/210"⟩, ⟨185, "DU/2009/1240"⟩, ⟨238, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/1354"⟩, ⟨44, "DU/2023/1478"⟩, ⟨45, "DU/2023/569"⟩, ⟨56, "DU/2023/1082"⟩, ⟨128, "DU/2023/1465"⟩, ⟨179, "DU/2023/1356"⟩, ⟨185, "DU/2021/648"⟩, ⟨185, "DU/2023/1270"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_2507
