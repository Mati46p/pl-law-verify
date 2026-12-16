import PlLaw.Ext

/-! DU/1995/433: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_433
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1976/121" => .uchylony
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1992/19" => .uchylony
  | "DU/1994/36" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2011/1203" => .obowiazujacy
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2021/1048" => .uchylony
  | "DU/2022/1623" => .uchylony
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/120" => .uchylony
  | "DU/2023/1550" => .uchylony
  | "DU/2023/1598" => .obowiazujacy
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1872" => .obowiazujacy
  | "DU/2023/2112" => .uchylony
  | "DU/2023/2505" => .uchylony
  | "DU/2023/2760" => .obowiazujacy
  | "DU/2023/295" => .obowiazujacy
  | "DU/2023/725" => .obowiazujacy
  | "DU/2024/1006" => .uchylony
  | "DU/2024/1061" => .uchylony
  | "DU/2024/1089" => .obowiazujacy
  | "DU/2024/1145" => .uchylony
  | "DU/2024/1165" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/127" => .uchylony
  | "DU/2024/145" => .uchylony
  | "DU/2024/248" => .uchylony
  | "DU/2024/325" => .uchylony
  | "DU/2024/44" => .uchylony
  | "DU/2024/619" => .obowiazujacy
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2024/859" => .obowiazujacy
  | "DU/2024/915" => .uchylony
  | "DU/2024/98" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1872"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1995/433"⟩, ⟨1, "DU/2023/1872"⟩, ⟨16, "DU/2023/1688"⟩, ⟨16, "DU/1994/388"⟩, ⟨17, "DU/2015/1322"⟩, ⟨31, "DU/2023/295"⟩, ⟨31, "DU/2023/1598"⟩, ⟨31, "DU/2024/619"⟩, ⟨31, "DU/1994/591"⟩, ⟨36, "DU/2024/1222"⟩, ⟨36, "DU/1997/741"⟩, ⟨37, "DU/1997/741"⟩, ⟨80, "DU/1994/36"⟩, ⟨148, "DU/1964/93"⟩, ⟨149, "DU/1964/93"⟩, ⟨154, "DU/1964/93"⟩, ⟨173, "DU/2015/1322"⟩, ⟨177, "DU/2023/2760"⟩, ⟨177, "DU/2024/858"⟩, ⟨177, "DU/2024/859"⟩, ⟨177, "DU/2024/1222"⟩, ⟨177, "DU/1966/151"⟩, ⟨221, "DU/1966/151"⟩, ⟨222, "DU/1966/151"⟩, ⟨226, "DU/2024/858"⟩, ⟨226, "DU/2024/1089"⟩, ⟨226, "DU/2024/1165"⟩, ⟨226, "DU/1997/776"⟩, ⟨268, "DU/2024/834"⟩, ⟨268, "DU/2024/1089"⟩, ⟨268, "DU/2024/1222"⟩, ⟨268, "DU/2022/655"⟩, ⟨269, "DU/2022/655"⟩, ⟨296, "DU/2011/1203"⟩, ⟨298, "DU/2011/1203"⟩, ⟨334, "DU/2011/1203"⟩, ⟨351, "DU/2011/1203"⟩, ⟨353, "DU/2011/1203"⟩, ⟨438, "DU/2015/1322"⟩, ⟨443, "DU/2015/1322"⟩, ⟨444, "DU/1964/93"⟩, ⟨447, "DU/2023/725"⟩, ⟨447, "DU/2001/733"⟩, ⟨452, "DU/2024/1089"⟩, ⟨452, "DU/2024/1222"⟩, ⟨452, "DU/1990/179"⟩, ⟨453, "DU/2024/1089"⟩, ⟨453, "DU/2024/1222"⟩, ⟨453, "DU/1990/462"⟩, ⟨454, "DU/2024/1089"⟩, ⟨454, "DU/1991/400"⟩, ⟨455, "DU/2024/1222"⟩, ⟨455, "DU/2018/138"⟩, ⟨490, "DU/2022/655"⟩, ⟨502, "DU/1994/36"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1623"⟩, ⟨16, "DU/2021/1048"⟩, ⟨17, "DU/2024/98"⟩, ⟨31, "DU/2023/120"⟩, ⟨36, "DU/2024/1145"⟩, ⟨80, "DU/1992/19"⟩, ⟨80, "DU/1976/121"⟩, ⟨148, "DU/2024/1061"⟩, ⟨149, "DU/2023/1550"⟩, ⟨177, "DU/2023/2505"⟩, ⟨226, "DU/2024/44"⟩, ⟨268, "DU/2024/248"⟩, ⟨296, "DU/2023/2112"⟩, ⟨452, "DU/2024/145"⟩, ⟨452, "DU/2024/1006"⟩, ⟨453, "DU/2024/915"⟩, ⟨454, "DU/2024/127"⟩, ⟨455, "DU/2024/325"⟩, ⟨502, "DU/1992/19"⟩, ⟨502, "DU/1976/121"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_433
