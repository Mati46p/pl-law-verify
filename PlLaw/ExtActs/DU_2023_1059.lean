import PlLaw.Ext

/-! DU/2023/1059: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1059
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2021/1043" => .uchylony
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2022/143" => .uchylony
  | "DU/2022/1634" => .uchylony
  | "DU/2022/1846" => .obowiazujacy
  | "DU/2022/2073" => .uchylony
  | "DU/2022/2180" => .obowiazujacy
  | "DU/2022/2324" => .uchylony
  | "DU/2022/2339" => .obowiazujacy
  | "DU/2022/2540" => .uchylony
  | "DU/2022/2587" => .uchylony
  | "DU/2022/2640" => .obowiazujacy
  | "DU/2022/2647" => .uchylony
  | "DU/2022/2651" => .uchylony
  | "DU/2022/2707" => .obowiazujacy
  | "DU/2022/479" => .uchylony
  | "DU/2022/931" => .uchylony
  | "DU/2023/180" => .obowiazujacy
  | "DU/2023/326" => .obowiazujacy
  | "DU/2023/556" => .obowiazujacy
  | "DU/2023/615" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/825" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/535"⟩, ⟨81, "DU/1966/151"⟩, ⟨86, "DU/2004/535"⟩, ⟨87, "DU/2022/1846"⟩, ⟨87, "DU/2022/2180"⟩, ⟨87, "DU/2023/326"⟩, ⟨87, "DU/2023/803"⟩, ⟨87, "DU/1983/207"⟩, ⟨94, "DU/1991/350"⟩, ⟨127, "DU/1992/86"⟩, ⟨130, "DU/2022/2339"⟩, ⟨130, "DU/2022/2640"⟩, ⟨130, "DU/2022/2707"⟩, ⟨130, "DU/2023/180"⟩, ⟨130, "DU/2023/825"⟩, ⟨130, "DU/1997/939"⟩, ⟨137, "DU/1997/926"⟩, ⟨150, "DU/1998/930"⟩, ⟨153, "DU/2004/622"⟩, ⟨159, "DU/2009/11"⟩, ⟨190, "DU/2009/1240"⟩, ⟨193, "DU/2016/1947"⟩, ⟨196, "DU/2021/2105"⟩, ⟨210, "DU/2022/2180"⟩, ⟨210, "DU/2022/2707"⟩, ⟨216, "DU/2023/556"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/931"⟩, ⟨81, "DU/2022/479"⟩, ⟨87, "DU/2021/1043"⟩, ⟨94, "DU/2022/2647"⟩, ⟨127, "DU/2022/2587"⟩, ⟨130, "DU/2022/2324"⟩, ⟨137, "DU/2022/2651"⟩, ⟨150, "DU/2022/2540"⟩, ⟨153, "DU/2022/2073"⟩, ⟨159, "DU/2022/143"⟩, ⟨190, "DU/2022/1634"⟩, ⟨193, "DU/2023/615"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1059
