import PlLaw.Ext

/-! DU/2020/425: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_425
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2004/76" => .obowiazujacy
  | "DU/2004/94" => .uchylony
  | "DU/2007/1033" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2012/1512" => .obowiazujacy
  | "DU/2013/455" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2019/972" => .uchylony
  | "DU/2020/424" => .obowiazujacy
  | "DU/2020/425" => .obowiazujacy
  | "DU/2021/129" => .obowiazujacy
  | "DU/2022/1124" => .uchylony
  | "DU/2022/1360" => .uchylony
  | "DU/2022/1370" => .obowiazujacy
  | "DU/2022/2337" => .obowiazujacy
  | "DU/2022/2339" => .obowiazujacy
  | "DU/2022/2702" => .uchylony
  | "DU/2022/2705" => .obowiazujacy
  | "DU/2022/546" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1235" => .obowiazujacy
  | "DU/2023/1285" => .obowiazujacy
  | "DU/2023/1465" => .uchylony
  | "DU/2023/185" => .obowiazujacy
  | "DU/2023/288" => .uchylony
  | "DU/2023/301" => .obowiazujacy
  | "DU/2023/326" => .obowiazujacy
  | "DU/2023/340" => .uchylony
  | "DU/2023/412" => .obowiazujacy
  | "DU/2023/569" => .uchylony
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/885" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/412"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2020/425"⟩, ⟨1, "DU/2023/412"⟩, ⟨9, "DU/2023/301"⟩, ⟨9, "DU/2020/424"⟩, ⟨12, "DU/2023/412"⟩, ⟨12, "DU/2013/455"⟩, ⟨15, "DU/2021/129"⟩, ⟨15, "DU/2012/1512"⟩, ⟨16, "DU/2022/546"⟩, ⟨16, "DU/2001/811"⟩, ⟨18, "DU/2007/1033"⟩, ⟨37, "DU/1974/141"⟩, ⟨101, "DU/2020/424"⟩, ⟨124, "DU/2023/803"⟩, ⟨124, "DU/1960/168"⟩, ⟨229, "DU/2022/2337"⟩, ⟨229, "DU/2022/2339"⟩, ⟨229, "DU/2023/326"⟩, ⟨229, "DU/2023/1285"⟩, ⟨229, "DU/1964/93"⟩, ⟨297, "DU/2022/2705"⟩, ⟨297, "DU/2023/185"⟩, ⟨297, "DU/2023/1234"⟩, ⟨297, "DU/2011/1039"⟩, ⟨302, "DU/2004/76"⟩, ⟨303, "DU/2020/424"⟩, ⟨309, "DU/2004/76"⟩, ⟨326, "DU/2023/1235"⟩, ⟨326, "DU/2022/1370"⟩, ⟨327, "DU/2022/1370"⟩, ⟨330, "DU/2004/76"⟩, ⟨340, "DU/2012/1512"⟩, ⟨416, "DU/2001/1148"⟩, ⟨420, "DU/2019/2020"⟩, ⟨461, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/288"⟩, ⟨12, "DU/2023/340"⟩, ⟨18, "DU/2023/569"⟩, ⟨37, "DU/2023/1465"⟩, ⟨124, "DU/2023/775"⟩, ⟨229, "DU/2022/1360"⟩, ⟨297, "DU/2022/2702"⟩, ⟨302, "DU/2023/885"⟩, ⟨416, "DU/2022/1124"⟩, ⟨420, "DU/2019/972"⟩, ⟨420, "DU/2004/94"⟩, ⟨425, "DU/2004/94"⟩, ⟨426, "DU/2004/94"⟩, ⟨427, "DU/2004/94"⟩, ⟨428, "DU/2004/94"⟩, ⟨429, "DU/2004/94"⟩, ⟨431, "DU/2004/94"⟩, ⟨432, "DU/2004/94"⟩, ⟨433, "DU/2004/94"⟩, ⟨435, "DU/2004/94"⟩, ⟨436, "DU/2004/94"⟩, ⟨439, "DU/2004/94"⟩, ⟨440, "DU/2004/94"⟩, ⟨442, "DU/2004/94"⟩, ⟨443, "DU/2004/94"⟩, ⟨445, "DU/2004/94"⟩, ⟨446, "DU/2004/94"⟩, ⟨447, "DU/2004/94"⟩, ⟨448, "DU/2004/94"⟩, ⟨481, "DU/2004/94"⟩, ⟨482, "DU/2004/94"⟩, ⟨483, "DU/2004/94"⟩, ⟨484, "DU/2004/94"⟩, ⟨485, "DU/2004/94"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_425
